// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.29 <0.9.0;

import { Test } from "forge-std/src/Test.sol";
import { console2 } from "forge-std/src/console2.sol";

import { MKR } from "./token/MKR.sol";
import { DAI } from "./token/DAI.sol";
import { WETH } from "./token/WETH.sol";
import { UniswapV2Factory } from "../src/UniswapV2Factory.sol";
import { UniswapV2Router } from "../src/UniswapV2Router.sol";
import { UniswapV2Pair } from "../src/UniswapV2Pair.sol";

contract BaseTest is Test {
    DAI internal DAI_TOKEN;
    MKR internal MKR_TOKEN;
    WETH internal WETH_TOKEN;

    UniswapV2Factory internal UNISWAP_V2_FACTORY;
    UniswapV2Router internal UNISWAP_V2_ROUTER;

    address internal ADMIN;
    address internal USER;

    function setUp() public virtual {
        // bytes memory bytecode = type(UniswapV2Pair).creationCode;
        // bytes32 initHashForUniswapV2Library = keccak256(bytecode);
        // console2.logBytes32(initHashForUniswapV2Library);
        DAI_TOKEN = new DAI();
        MKR_TOKEN = new MKR();
        WETH_TOKEN = new WETH();

        ADMIN = vm.addr(36);
        USER = vm.addr(18);

        UNISWAP_V2_FACTORY = new UniswapV2Factory(ADMIN);
        UNISWAP_V2_ROUTER = new UniswapV2Router(address(UNISWAP_V2_FACTORY), address(WETH_TOKEN));
    }
}
