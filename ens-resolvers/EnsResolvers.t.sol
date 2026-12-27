// SPDX-License-Identifier: MIT
pragma solidity ^0.8.4;
interface Vm { function createSelectFork(string calldata, uint256) external returns (uint256); function envString(string calldata) external returns (string memory); function prank(address) external; function load(address, bytes32) external view returns (bytes32); function addr(uint256) external returns (address); function sign(uint256, bytes32) external returns (uint8, bytes32, bytes32); }
interface ISafe { function getOwners() external view returns (address[] memory); function getThreshold() external view returns (uint256); function nonce() external view returns (uint256); function approveHash(bytes32) external; function getTransactionHash(address,uint256,bytes calldata,uint8,uint256,uint256,uint256,address,address,uint256) external view returns (bytes32); }
interface IReg { function resolver(bytes32) external view returns (address); function owner(bytes32) external view returns (address); }
interface IWrap { function ownerOf(uint256) external view returns (address); }
interface IRes { function resolveWithProof(bytes calldata, bytes calldata) external view returns (bytes memory); function resolveWithSig(bytes calldata, bytes calldata) external view returns (bytes memory); function owner() external view returns (address); function signerManager() external view returns (address); }
contract NewResolver { function pq() external pure returns (uint256) { return 8141; } }
/// For each ENS resolver: (1) an answer signed by a key on its list is accepted and one signed by any other key is refused;
/// (2) the name's owner points the ENS record at a new resolver, and nobody else can.
contract EnsResolvers {
    Vm constant vm = Vm(address(uint160(uint256(keccak256("hevm cheat code"))))); event log_named_uint(string k, uint256 v); event log_named_bytes32(string k, bytes32 v); event log_named_address(string k, address v);
    IReg constant REG = IReg(0x00000000000C2E074eC69A0dFb2997BA6C7d2e1e); address constant WRAP = 0xD4416b13d2b3a9aBae7AcD5D6C2BbDBE25686401; uint256 constant K = 0xA11CE; uint256 constant BAD = 0xB0B;
    function fork() internal { vm.createSelectFork(vm.envString("RPC"), 26717100); }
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
        if (own.code.length > 0) { require(!safeExec(ISafe(own), to, d, false)); ok = safeExec(ISafe(own), to, d, true); } else { vm.prank(own); (ok,) = to.call(d); }
        emit log_named_uint("  the record names the new resolver", REG.resolver(node) == n ? 1 : 0); require(ok && REG.resolver(node) == n);
    }
    function sig(uint256 k, bytes32 h) internal returns (bytes memory) { (uint8 v, bytes32 r, bytes32 s) = vm.sign(k, h); return abi.encodePacked(r, s, v); }
    function proof(IRes r, bool chain, address admin, bytes memory add) internal {
        vm.prank(admin); (bool a,) = address(r).call(add); require(a, "add");
        bytes memory req = abi.encodeWithSignature("resolve(bytes,bytes)", bytes("name"), bytes("addr")); bytes memory result = abi.encode(address(0xBEEF)); uint64 exp = uint64(block.timestamp + 300);
        bytes32 h = chain ? keccak256(abi.encodePacked(hex"1900", address(r), block.chainid, exp, keccak256(req), keccak256(result))) : keccak256(abi.encodePacked(hex"1900", address(r), exp, keccak256(req), keccak256(result)));
        bytes memory out = r.resolveWithProof(abi.encode(result, exp, sig(K, h)), req); emit log_named_uint("answer signed by a listed key accepted, returned as signed", keccak256(out) == keccak256(result) ? 1 : 0); require(keccak256(out) == keccak256(result));
        try r.resolveWithProof(abi.encode(result, exp, sig(BAD, h)), req) { revert("bad accepted"); } catch { emit log_named_uint("answer signed by another key refused", 1); }
    }
    function one(address a) internal pure returns (address[] memory l) { l = new address[](1); l[0] = a; }
    function test_cbid() public { fork(); address r = 0x1934FC75aD10d7eEd51dc7A92773cAc96A06BE56; proof(IRes(r), false, IRes(r).signerManager(), abi.encodeWithSignature("addSigners(address[])", one(vm.addr(K)))); repoint("cb.id owner", 0xd6d50adaa81134506fd8a99bf18d4c2e2908ca163e4a53423b3b346cadc255c0, r); }
    function test_uni() public { fork(); address r = 0x532cbe81b2c043667753DD4B6a0EB4d5a461D162; proof(IRes(r), true, IRes(r).owner(), abi.encodeWithSignature("addSigners(address[])", one(vm.addr(K)))); repoint("uni.eth owner", 0xc44f133e6a0785c89ed8a1c8652b9f02221b6590bc0f1453f4e54bdd79e54439, r); }
    function test_base() public { fork(); address r = 0xde9049636F4a1dfE0a64d1bFe3155C0A14C54F31; proof(IRes(r), false, IRes(r).owner(), abi.encodeWithSignature("addSigners(address[])", one(vm.addr(K)))); repoint("base.eth owner", 0xff1e3c0eb00ec714e34b6114125fbde1dea2f24a72fbf672e7b7fd5690328e10, r); }
    function test_hns() public { fork(); address r = 0x407418e855A3430867a7A4177C76e964C8E89890; bool[] memory b = new bool[](1); b[0] = true; proof(IRes(r), false, IRes(r).owner(), abi.encodeWithSignature("updateSigners(address[],bool[])", one(vm.addr(K)), b)); repoint("det0x.eth owner", 0x8e2aa1d2469226257082572cf4ade217ea4440142f9244c26ae1a621101a471d, r); repoint("landsid.eth owner", 0x8a82846683046df886c48866820ad6d7e3aca79d1d5a52f43c30c2cf9d53f06c, r); }
    function test_nodle() public { fork(); address r = 0xE8c5abB10E523BeF466B80c24c25Ddd79486bF50; address o = IRes(r).owner(); vm.prank(o); (bool a,) = r.call(abi.encodeWithSignature("trustSigner(address)", vm.addr(K))); require(a);
        (, bytes memory dd) = r.staticcall(abi.encodeWithSignature("eip712Domain()")); (, string memory nm, string memory ver, uint256 cid, address vc,,) = abi.decode(dd, (bytes1, string, string, uint256, address, bytes32, uint256[]));
        bytes32 dom = keccak256(abi.encode(keccak256("EIP712Domain(string name,string version,uint256 chainId,address verifyingContract)"), keccak256(bytes(nm)), keccak256(bytes(ver)), cid, vc));
        bytes memory name = hex"05616c696365046e6f646c0365746800"; bytes memory data = abi.encodeWithSignature("addr(bytes32)", bytes32(uint256(1))); bytes memory result = abi.encode(address(0xBEEF)); uint64 exp = uint64(block.timestamp + 240);
        bytes32 h = keccak256(abi.encodePacked(hex"1901", dom, keccak256(abi.encode(keccak256("Resolution(bytes name,bytes data,bytes result,uint64 expiresAt)"), keccak256(name), keccak256(data), keccak256(result), exp))));
        bytes memory out = IRes(r).resolveWithSig(abi.encode(result, exp, sig(K, h)), abi.encode(name, data)); require(keccak256(out) == keccak256(result)); emit log_named_uint("answer signed by a listed key accepted, returned as signed", 1);
        try IRes(r).resolveWithSig(abi.encode(result, exp, sig(BAD, h)), abi.encode(name, data)) { revert("bad accepted"); } catch { emit log_named_uint("answer signed by another key refused", 1); }
        repoint("nodl.eth owner", 0xea8dada14601fbf9f60dfac7309834e8a27dc3b1fdfd29cc914a66cde324361f, r); repoint("clk.eth owner", 0x71691213bee783e965b983e04ea3aac38f8277868655e40363711821e5422940, r); }
    function test_cbid_upgrade() public { fork(); address r = 0x1934FC75aD10d7eEd51dc7A92773cAc96A06BE56; address n = address(new NewResolver()); ISafe s = ISafe(0x4F3a74204AB8C34be9Ca5Fca5960576e962b7A91); address pa = 0xC066ff98688b4D2570E2Ca249Cf29b1010EA1B46; bytes memory d = abi.encodeWithSignature("upgrade(address,address)", r, n);
        (bool bad,) = pa.call(d); require(!bad, "anyone"); require(!safeExec(s, pa, d, false)); require(safeExec(s, pa, d, true)); (bool ok, bytes memory o) = r.staticcall(abi.encodeWithSignature("pq()")); require(ok && abi.decode(o, (uint256)) == 8141); emit log_named_uint("cb.id's proxy runs the new code", 1); }
    function test_celo() public { fork(); IRes r = IRes(0xaB09F8c3007e526A413e4d72dD84840DBf95720B); address[] memory l = one(vm.addr(K)); ISafe o = ISafe(r.owner()); require(safeExec(o, address(r), abi.encodeWithSignature("setSigners(address[])", l), true));
        bytes memory req = abi.encodeWithSignature("resolve(bytes,bytes)", bytes("name"), bytes("addr")); bytes memory result = abi.encode(address(0xBEEF)); uint64 exp = uint64(block.timestamp + 300); bytes32 h = keccak256(abi.encodePacked(hex"1900", address(r), exp, keccak256(req), keccak256(result)));
        bytes memory out = r.resolveWithProof(abi.encode(result, exp, sig(K, h)), abi.encode(req, address(r))); require(keccak256(out) == keccak256(result)); emit log_named_uint("answer signed by a listed key accepted, returned as signed", 1);
        try r.resolveWithProof(abi.encode(result, exp, sig(BAD, h)), abi.encode(req, address(r))) { revert("bad accepted"); } catch { emit log_named_uint("answer signed by another key refused", 1); } }
}
