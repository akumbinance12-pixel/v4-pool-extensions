// script/Deploy.s.sol
pragma solidity ^0.8.28;

import "forge-std/Script.sol";
import "forge-std/console.sol";

import {UniV3SwapExtension} from "../src/for-use/UniV3SwapExtension.sol";

// deploys the UniV3SwapExtension contract setup to buy back bnkr token and
// send it to the deployer
contract UniV3SwapExtensionScript is Script {
    address deployer = vm.envAddress("DEPLOYER_PUBLIC_KEY");
    uint256 deployerPrivateKey = vm.envUint("DEPLOYER_PRIVATE_KEY");

    // base clanker fee locker address
    address clankerFeeLocker = vm.envAddress("CLANKER_FEE_LOCKER");

    // base uniswap v3 router
    address uniV3Router = 0x2626664c2603336E57B271c5C0b26F421741e481;

    // bnkr configuration
    address inputToken = vm.envAddress("WETH");
    address outputToken = 0x22aF33FE49fD1Fa80c7149773dDe5890D3c76F3b;
    uint24 uniV3Fee = 10_000;

    address staticHookV2 = vm.envAddress("CLANKER_HOOK_STATIC_V2");
    address dynamicHookV2 = vm.envAddress("CLANKER_HOOK_DYNAMIC_V2");

    function run() external {
        vm.startBroadcast(deployerPrivateKey);

        console.log("Deployer:", msg.sender);

        address[] memory approvedHooks = new address[](2);
        approvedHooks[0] = staticHookV2;
        approvedHooks[1] = dynamicHookV2;

        UniV3SwapExtension uniV3SwapBack = new UniV3SwapExtension(
            deployer,
            clankerFeeLocker,
            uniV3Router,
            inputToken,
            outputToken,
            uniV3Fee,
            deployer,
            address(0),
            100,
            approvedHooks
        );
        console.log("UniV3SwapBack deployed:", address(uniV3SwapBack));
    }
}
