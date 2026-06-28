pragma solidity ^0.8.34;

import {Script} from "forge-std/Script.sol";
import {WorldCupPredictionMarket} from "../contracts/WorldCupPredictionMarket.sol";

contract DeployWorldCupPredictionMarket is Script {
    address constant FORWARDER = 0x15fC6ae953E024d975e77382eEeC56A9101f9F88;

    function run() external returns (WorldCupPredictionMarket market) {
        vm.startBroadcast(vm.envUint("CRE_ETH_PRIVATE_KEY"));
        market = new WorldCupPredictionMarket(FORWARDER);
        vm.stopBroadcast();
    }
}
