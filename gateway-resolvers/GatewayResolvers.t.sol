// SPDX-License-Identifier: MIT
pragma solidity ^0.8.4;
interface Vm { function createSelectFork(string calldata, uint256) external returns (uint256); function envString(string calldata) external returns (string memory); function prank(address) external; function load(address, bytes32) external view returns (bytes32); function addr(uint256) external returns (address); function sign(uint256, bytes32) external returns (uint8, bytes32, bytes32); }
interface ISafe { function getOwners() external view returns (address[] memory); function getThreshold() external view returns (uint256); function nonce() external view returns (uint256); function approveHash(bytes32) external; function getTransactionHash(address,uint256,bytes calldata,uint8,uint256,uint256,uint256,address,address,uint256) external view returns (bytes32); }
interface IReg { function resolver(bytes32) external view returns (address); function owner(bytes32) external view returns (address); }
interface IWrap { function ownerOf(uint256) external view returns (address); }
interface IRes { function resolveWithProof(bytes calldata, bytes calldata) external view returns (bytes memory); function resolveWithSig(bytes calldata, bytes calldata) external view returns (bytes memory); function owner() external view returns (address); function signerManager() external view returns (address); }
contract NewResolver { function pq() external pure returns (uint256) { return 8141; } }
/// Who can move each ENS name off its resolver: the name's owner points the record at a new resolver, and nobody else can.
contract LowResolvers {
    Vm constant vm = Vm(address(uint160(uint256(keccak256("hevm cheat code"))))); event log_named_uint(string k, uint256 v); event log_named_bytes32(string k, bytes32 v); event log_named_address(string k, address v);
    IReg constant REG = IReg(0x00000000000C2E074eC69A0dFb2997BA6C7d2e1e); address constant WRAP = 0xD4416b13d2b3a9aBae7AcD5D6C2BbDBE25686401; uint256 constant K = 0xA11CE; uint256 constant BAD = 0xB0B;
    function fork() internal { vm.createSelectFork(vm.envString("RPC"), 26700000); }
    function safeExec(ISafe s, address to, bytes memory d, bool enough) internal returns (bool ok) {
        emit log_named_bytes32("  Safe guard slot", vm.load(address(s), 0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8));
        address[] memory o = s.getOwners(); uint256 t = s.getThreshold(); if (!enough) t--;
        for (uint256 i; i < o.length; i++) for (uint256 j = i + 1; j < o.length; j++) if (o[j] < o[i]) (o[i], o[j]) = (o[j], o[i]);
        bytes32 h = s.getTransactionHash(to, 0, d, 0, 0, 0, 0, address(0), address(0), s.nonce()); bytes memory sig;
        for (uint256 i; i < t; i++) { vm.prank(o[i]); s.approveHash(h); sig = abi.encodePacked(sig, bytes32(uint256(uint160(o[i]))), bytes32(0), uint8(1)); }
        (ok,) = address(s).call(abi.encodeWithSignature("execTransaction(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,bytes)", to, 0, d, 0, 0, 0, 0, address(0), address(0), sig));
        emit log_named_uint(enough ? "  execTransaction with the threshold's approvals" : "  execTransaction one approval short", ok ? 1 : 0);
    }
    function repoint(string memory name, bytes32 node, address res) internal {
        address n = address(new NewResolver()); require(REG.resolver(node) == res, "resolver"); address to = address(REG); address own = REG.owner(node); if (own == WRAP) { to = WRAP; own = IWrap(WRAP).ownerOf(uint256(node)); }
        emit log_named_address(name, own); bytes memory d = abi.encodeWithSignature("setResolver(bytes32,address)", node, n);
        (bool bad,) = to.call(d); require(!bad, "anyone"); bool ok;
        if (own.code.length > 0 && own.code.length != 23) { require(!safeExec(ISafe(own), to, d, false)); ok = safeExec(ISafe(own), to, d, true); } else { vm.prank(own); (ok,) = to.call(d); }
        emit log_named_uint("  the record names the new resolver", REG.resolver(node) == n ? 1 : 0); require(ok && REG.resolver(node) == n);
    }
    function test_37215dd8() public { fork(); repoint("hoodfi.eth owner", 0xb0980c3db890435aa3bc1c5757af64631a1f49e66f032ad39f7d328f909ea413, 0x37215Dd89D0Fd4ea0Dbce690bDe58490fB7f7cF2); }
    function test_95dea872() public { fork(); address r = 0x95dea87297bcC938e9fB37611E78304A48bE9A45; bytes32 node = 0xf44fe93c9c4cfe2db6acc8f522f71a0d55f1e61b37360c1fe8f79c72c885f18c; bytes32 parent = 0x5f8d30d6d2afdb311144bef4a0d4582549c2bfbdcf0910113f1ff6b3fee8ec76; require(REG.resolver(node) == r); address own = IWrap(WRAP).ownerOf(uint256(node)); address n = address(new NewResolver()); bytes memory d = abi.encodeWithSignature("setSubnodeRecord(bytes32,string,address,address,uint64,uint32,uint64)", parent, "quality123", own, n, uint64(0), uint32(0), uint64(0));
        ISafe s = ISafe(IWrap(WRAP).ownerOf(uint256(parent))); emit log_named_address("nlayer.group owner", address(s)); (bool bad,) = WRAP.call(d); require(!bad, "anyone"); require(!safeExec(s, WRAP, d, false)); require(safeExec(s, WRAP, d, true)); emit log_named_uint("  quality123.nlayer.group names the new resolver, same owner", REG.resolver(node) == n && IWrap(WRAP).ownerOf(uint256(node)) == own ? 1 : 0); require(REG.resolver(node) == n && IWrap(WRAP).ownerOf(uint256(node)) == own); }
    function test_0a67542c() public { fork(); repoint("name 0x8664f880 owner", 0x8664f8807f700fdabab3f93215fff65b019961d48c91c300254dc7c660cc3abd, 0x0A67542cbD8d71CB760d1EeB5a4b4a77ea35Ff9b); repoint("thbt.eth owner", 0xbe62861b5d8e475536757ca6a7aecfb879f9f6a2c7806ba45d7471b99a58f498, 0x0A67542cbD8d71CB760d1EeB5a4b4a77ea35Ff9b); repoint("name 0x2018ec49 owner", 0x2018ec49760523290fb9aac72559b6114de546dd326b10609676034a83f53a72, 0x0A67542cbD8d71CB760d1EeB5a4b4a77ea35Ff9b); repoint("shivamsrivastava.eth owner", 0x516ab54a146671a28579c440a64783695f658e687608feac6d96dc70a8ddb02a, 0x0A67542cbD8d71CB760d1EeB5a4b4a77ea35Ff9b); }
    function test_9ebf72db() public { fork(); repoint("facet.eth owner", 0x989e4539d443b3938e18a18fedbb006a952f3b42bb47004fe1bfd15da58728e1, 0x9EbF72db09Cb24C50E9268ACfCfDBa5169C5c600); }
    function test_f8dbb995() public { fork(); repoint("name 0xa8ac5a9e owner", 0xa8ac5a9e11e8d315f783258b527fc1e8eeee7bc7b8056aab0a1fa407a27a7852, 0xf8dbB995ee1A6AbE1B78e1DC92ab6d9119413Ec4); }
    function test_0e451aaa() public { fork(); repoint("test.nox.eth owner", 0x890bdde714cfe67bff99ce5f2236dc4bcaaa0f748aba46fa3fa3d3af04af2bce, 0x0e451aAA6c230bF4717bb746aD1cb56F19936613); }
    function test_2a12fc09() public { fork(); repoint("name 0xf1e06877 owner", 0xf1e068777b75377f27516540464785881e65f0938a0e1f0d1835b733ff25e562, 0x2a12Fc09c8034767e4B681aa069960E72d6a0803); repoint("name 0x48684576 owner", 0x48684576171e10fb04e01ec65157bd8b7e59994524702475555a6e38fa3d0a67, 0x2a12Fc09c8034767e4B681aa069960E72d6a0803); repoint("nimi.id owner", 0x6e4a0ae903b1446939682471a0177018dcf42952e77bef76c53dde8828340445, 0x2a12Fc09c8034767e4B681aa069960E72d6a0803); }
    function test_328949ae() public { fork(); repoint("squads.id owner", 0x7fa20db15fe451979251bde76362c0b7f90c532c70e0f4952ca5ebb0b9aa77ea, 0x328949AeF38C8643b73D10038142058844f60F0B); }
    function test_9acf3162() public { fork(); repoint("fkey.id owner", 0x1868839acf4dc7b4a8c54131220b61009f91df235b0609a3769491a261b5f633, 0x9AcF316290AaA62edafdDDaC48B124032C36EB3c); repoint("fkey.eth owner", 0x96e95570f08eefbf756475d80667949312b814278e1e7baf8bc8543d8e4bee3f, 0x9AcF316290AaA62edafdDDaC48B124032C36EB3c); }
    function test_dedfa3eb() public { fork(); repoint("curvy.name owner", 0x324932522ffbc837613ba81f93e7ff4f7ce83ad022644ce9a3504f4ee47c4d7b, 0xDEDfA3EB7E41596F929dc6106DE3b62151A5A664); }
    function test_f11eb8f6() public { fork(); repoint("x402card.eth owner", 0x8acf298c7886505c71778f1b7891c8beabadd14e19414ac5ed8f7f92e93e5fea, 0xF11eb8F6fBD761c25BD01064Bab2E48aD90792A0); repoint("xcard.eth owner", 0x5504b0eb85da1c30350b588f0064ad580434fdf8a7b62f2b20abb59b1cf1b88c, 0xF11eb8F6fBD761c25BD01064Bab2E48aD90792A0); }
    function test_6c11e3cb() public { fork(); repoint("gabhru.eth owner", 0xf84f7430dd93b6e0f17b948c5d022fe48a33be365d0fca0a8ede3a7b893da1b6, 0x6C11e3cB958C84Cfd339123A2b9C4196C755f777); }
    function test_5bf038c1() public { fork(); repoint("rwa-id.eth owner", 0xe560d9c28239bdc04a0064c1a6473ce3a69ac03d1a8a39daedbdf2296db4892f, 0x5Bf038c11A81E84795f1078A30A6eCF64fD5E5e0); }
    function test_10adccea() public { fork(); repoint("somatech.eth owner", 0xc2cb2567fd4db813870861e1b329177430a2ec3f42c9b3b61e54db80c24ca05b, 0x10aDcCeaC26546Aa44D0d9912abF554b51B6A1c9); }
}
