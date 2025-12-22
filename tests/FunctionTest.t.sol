// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.29 <0.9.0;

import { console2 } from "forge-std/src/console2.sol";
import { BaseTest } from "./Base.t.sol";

contract FunctionTest is BaseTest {
    function testCreatePair() public {
        address pairAddress = UNISWAP_V2_FACTORY.createPair(address(DAI_TOKEN), address(MKR_TOKEN));
        console2.log("Pair Address:", pairAddress);
        address fetchedPairAddress = UNISWAP_V2_FACTORY.getPair(address(DAI_TOKEN), address(MKR_TOKEN));
        assertEq(pairAddress, fetchedPairAddress, "Pair addresses do not match");
    }

    function testCreatePairRevertIfExists() public {
        UNISWAP_V2_FACTORY.createPair(address(DAI_TOKEN), address(MKR_TOKEN));
        vm.expectRevert();
        UNISWAP_V2_FACTORY.createPair(address(MKR_TOKEN), address(DAI_TOKEN));
    }

    function testCreatePairRevertIfSameToken() public {
        vm.expectRevert();
        UNISWAP_V2_FACTORY.createPair(address(DAI_TOKEN), address(DAI_TOKEN));
    }

    function testCreatePairRevertIfZeroAddress() public {
        vm.expectRevert();
        UNISWAP_V2_FACTORY.createPair(address(0), address(DAI_TOKEN));
    }

    function testAllPairsLength() public {
        assertEq(UNISWAP_V2_FACTORY.allPairsLength(), 0, "Initial pairs length should be 0");
        UNISWAP_V2_FACTORY.createPair(address(DAI_TOKEN), address(MKR_TOKEN));
        assertEq(UNISWAP_V2_FACTORY.allPairsLength(), 1);
        UNISWAP_V2_FACTORY.createPair(address(DAI_TOKEN), address(WETH_TOKEN));
        assertEq(UNISWAP_V2_FACTORY.allPairsLength(), 2);
    }
}
