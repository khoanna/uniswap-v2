// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.29 <0.9.0;

import { console2 } from "forge-std/src/console2.sol";
import { BaseTest } from "./Base.t.sol";
import { UniswapV2Pair } from "../src/UniswapV2Pair.sol";

contract MathTest is BaseTest {
    function testAddLiquidity() public {
        vm.startPrank(USER);

        DAI_TOKEN.mint(USER, 5000 ether);
        MKR_TOKEN.mint(USER, 5000 ether);

        uint256 amountADesired = 1000 ether;
        uint256 amountBDesired = 2000 ether;
        uint256 amountAMin = 900 ether;
        uint256 amountBMin = 1800 ether;

        DAI_TOKEN.approve(address(UNISWAP_V2_ROUTER), amountADesired);
        MKR_TOKEN.approve(address(UNISWAP_V2_ROUTER), amountBDesired);

        (uint256 amountA, uint256 amountB,) = UNISWAP_V2_ROUTER.addLiquidity(
            address(DAI_TOKEN),
            address(MKR_TOKEN),
            amountADesired,
            amountBDesired,
            amountAMin,
            amountBMin,
            USER, 
            block.timestamp + 300
        );

        vm.stopPrank();

        address token0 = UniswapV2Pair(
            UNISWAP_V2_FACTORY.getPair(address(DAI_TOKEN), address(MKR_TOKEN))
        ).token0();

        (uint256 reserve0, uint256 reserve1,) = UniswapV2Pair(
            UNISWAP_V2_FACTORY.getPair(address(DAI_TOKEN), address(MKR_TOKEN))
        ).getReserves();

        if (address(DAI_TOKEN) == token0) {
            assert(reserve0 == amountA);
            assert(reserve1 == amountB);
        } else {
            assert(reserve0 == amountB);
            assert(reserve1 == amountA);
        }
    }

    function testAddLiquiditySeveralTimes() public {
        vm.startPrank(USER);

        DAI_TOKEN.mint(USER, 5000 ether);
        MKR_TOKEN.mint(USER, 5000 ether);

        uint256 amountDAIDesired1 = 1000 ether;
        uint256 amountMKRDesired1 = 2000 ether;
        uint256 amountDAIMin1 = 900 ether;
        uint256 amountMKRMin1 = 1800 ether;

        uint256 amountDAIDesired2 = 2000 ether;
        uint256 amountMKRDesired2 = 3000 ether;
        uint256 amountDAIMin2 = 1000 ether;
        uint256 amountMKRMin2 = 2000 ether;

        DAI_TOKEN.approve(address(UNISWAP_V2_ROUTER), 3000 ether);
        MKR_TOKEN.approve(address(UNISWAP_V2_ROUTER), 5000 ether);

        (uint256 amountA1, uint256 amountB1,) = UNISWAP_V2_ROUTER.addLiquidity(
            address(DAI_TOKEN),
            address(MKR_TOKEN),
            amountDAIDesired1,
            amountMKRDesired1,
            amountDAIMin1,
            amountMKRMin1,
            USER, 
            block.timestamp + 300
        );

        (uint256 amountA2, uint256 amountB2,) = UNISWAP_V2_ROUTER.addLiquidity(
            address(DAI_TOKEN),
            address(MKR_TOKEN),
            amountDAIDesired2,
            amountMKRDesired2,
            amountDAIMin2,
            amountMKRMin2,
            USER, 
            block.timestamp + 300
        );

        vm.stopPrank();
        
        address token0 = UniswapV2Pair(
            UNISWAP_V2_FACTORY.getPair(address(DAI_TOKEN), address(MKR_TOKEN))
        ).token0();

        (uint256 reserve0, uint256 reserve1,) = UniswapV2Pair(
            UNISWAP_V2_FACTORY.getPair(address(DAI_TOKEN), address(MKR_TOKEN))
        ).getReserves();

        uint256 MKR_PRICE = (token0 == address(MKR_TOKEN))
            ? reserve1 * 1e18 / reserve0
            : reserve0 * 1e18 / reserve1;

        assert(MKR_PRICE == (1000)*1e18/(2000));
    }
}