# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Golden Key Society's whitelist mints fail if the signer takes real code

Contract: GoldenKeySociety 0xe317e195493a5fee488929b3ec7a9ac05ee1800e
Found by: ecrecover-caller-census · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0xe317e195493a5fee488929b3ec7a9ac05ee1800e#code)

Why this severity: A notice: whitelist mints fail once the signer key's account takes real code, and the key cannot be replaced.

Not fixed by the amended EIP-8151: third-party

What happens: Whitelist mints need a signature from one signer key, set at deployment. If that key's account takes real code, its signatures fail unless it vouches; EIP-7702 delegations still work. Minters send signatures; a failed one loses the mint while public sale is shut, and they cannot make the key vouch.

What the team can do: Deploy a successor with a new signer key before that key's account takes real code; this contract cannot change its key.

Evidence:
- [The verified source](https://etherscan.io/address/0xe317e195493a5fee488929b3ec7a9ac05ee1800e#code): the key is set in the constructor (line 1184) and compared at line 1225.
- [The owner's account](https://etherscan.io/address/0x0084b4fe8c84fc8971607338c8aad1f56a6e4eaa) is live. At this block the mint is paused and both sales are shut; the owner can reopen them.
- [The amended EIP-8151 text](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md): an account with real code returns no address unless it vouches for the call.

# Sentences of What happens

- what-1: Whitelist mints need a signature from one signer key, set at deployment.  (checks: signer, ctor, read, recover-fn)
- what-2: If that key's account takes real code, its signatures fail unless it vouches; EIP-7702 delegations still work.  (checks: eip-spec, signer-code)
- what-3: Minters send signatures; a failed one loses the mint while public sale is shut, and they cannot make the key vouch.  (checks: mint-sender, mint-branch, pub-gate, pub-off, eip-spec)

# Other parts and their checks

- evidence-1: checks ctor, read
- evidence-2: checks owner, owner-nonce, paused, wl-off, pub-off, toggle-pause, toggle-wl, toggle-pub
- evidence-3: checks eip-spec
- justification: checks signer, ctor, eip-spec, paused
- action: checks no-setter, no-upgrade, impl-slot, ctor
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] signer: the signer key sits in slot 10 and is not zero
    {"storage": "0xe317e195493a5fee488929b3ec7a9ac05ee1800e", "slot": 10, "is": "0x00000000000000000000000015f267001c5d5a2b092833695521839e86fff89a"}
    found: 0x00000000000000000000000015f267001c5d5a2b092833695521839e86fff89a
- [ok] ctor: the constructor sets the signer key
    {"source": "0xe317e195493a5fee488929b3ec7a9ac05ee1800e", "file": "GoldenKeySociety.sol", "line": 1184, "has": "signerAddress = _signerAddress;"}
    found: GoldenKeySociety.sol lines 1184-1184 (the run's source cache): signerAddress = _signerAddress;
- [ok] read: the signature check compares the recovered address with the key
    {"source": "0xe317e195493a5fee488929b3ec7a9ac05ee1800e", "file": "GoldenKeySociety.sol", "line": 1225, "has": "return (recoverSigner(message, sig) == signerAddress);"}
    found: GoldenKeySociety.sol lines 1225-1225 (the run's source cache): return (recoverSigner(message, sig) == signerAddress);
- [ok] recover-fn: the recovery is an ecrecover call
    {"source": "0xe317e195493a5fee488929b3ec7a9ac05ee1800e", "file": "GoldenKeySociety.sol", "line": 1231, "has": "return ecrecover(message, v, r, s);"}
    found: GoldenKeySociety.sol lines 1231-1231 (the run's source cache): return ecrecover(message, v, r, s);
- [ok] gas-call: the recovery call forwards the gas left (GAS before STATICCALL)
    {"bytecode": "0xe317e195493a5fee488929b3ec7a9ac05ee1800e", "has": "6020604051602081039080840390855afa15"}
    found: present in 19,078 bytes
- [ok] no-setter: no function named setSigner(address)
    {"selector": "0xe317e195493a5fee488929b3ec7a9ac05ee1800e", "fn": "setSigner(address)", "absent": true}
    found: 0x6c19e783 absent
- [ok] no-upgrade: no upgradeTo(address) function
    {"selector": "0xe317e195493a5fee488929b3ec7a9ac05ee1800e", "fn": "upgradeTo(address)", "absent": true}
    found: 0x3659cfe6 absent
- [ok] no-1271: no ERC-1271 isValidSignature function
    {"selector": "0xe317e195493a5fee488929b3ec7a9ac05ee1800e", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] impl-slot: the EIP-1967 implementation slot is empty
    {"storage": "0xe317e195493a5fee488929b3ec7a9ac05ee1800e", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] owner: the owner is 0x0084b4fe
    {"call": "0xe317e195493a5fee488929b3ec7a9ac05ee1800e", "fn": "owner()(address)", "is": "0x0084b4fe8c84fc8971607338c8aad1f56a6e4eaa"}
    found: 0x0084b4fe8c84fc8971607338c8aad1f56a6e4eaa
- [ok] owner-nonce: the owner account has sent 294 transactions by the block
    {"nonce": "0x0084b4fe8c84fc8971607338c8aad1f56a6e4eaa", "is": 294}
    found: 294
- [ok] paused: the mint is paused at the block
    {"call": "0xe317e195493a5fee488929b3ec7a9ac05ee1800e", "fn": "pause()(bool)", "is": true}
    found: True
- [ok] wl-off: the whitelist sale is shut at the block
    {"call": "0xe317e195493a5fee488929b3ec7a9ac05ee1800e", "fn": "whiteListSale()(bool)", "is": false}
    found: False
- [ok] pub-off: the public sale is shut at the block
    {"call": "0xe317e195493a5fee488929b3ec7a9ac05ee1800e", "fn": "publicSale()(bool)", "is": false}
    found: False
- [ok] toggle-pause: only the owner can toggle the pause
    {"source": "0xe317e195493a5fee488929b3ec7a9ac05ee1800e", "file": "GoldenKeySociety.sol", "line": 1296, "has": "function togglePause() public onlyOwner {"}
    found: GoldenKeySociety.sol lines 1296-1296 (the run's source cache): function togglePause() public onlyOwner {
- [ok] toggle-wl: only the owner can toggle the whitelist sale
    {"source": "0xe317e195493a5fee488929b3ec7a9ac05ee1800e", "file": "GoldenKeySociety.sol", "line": 1301, "has": "function toggleWhiteListSale() public onlyOwner {"}
    found: GoldenKeySociety.sol lines 1301-1301 (the run's source cache): function toggleWhiteListSale() public onlyOwner {
- [ok] toggle-pub: only the owner can toggle the public sale
    {"source": "0xe317e195493a5fee488929b3ec7a9ac05ee1800e", "file": "GoldenKeySociety.sol", "line": 1306, "has": "function togglePublicSale() public onlyOwner {"}
    found: GoldenKeySociety.sol lines 1306-1306 (the run's source cache): function togglePublicSale() public onlyOwner {
- [ok] mint-sender: the mint's caller is the sender of the transaction
    {"source": "0xe317e195493a5fee488929b3ec7a9ac05ee1800e", "file": "GoldenKeySociety.sol", "line": 1196, "has": "require(tx.origin == msg.sender,"}
    found: GoldenKeySociety.sol lines 1196-1196 (the run's source cache): require(tx.origin == msg.sender, "The caller is another contract");
- [ok] mint-branch: a valid signature takes the whitelist branch
    {"source": "0xe317e195493a5fee488929b3ec7a9ac05ee1800e", "file": "GoldenKeySociety.sol", "line": 1205, "has": "if(isValidData(msg.sender, sig) == true) {"}
    found: GoldenKeySociety.sol lines 1205-1205 (the run's source cache): if(isValidData(msg.sender, sig) == true) {
- [ok] pub-gate: the other branch needs the public sale to be open
    {"source": "0xe317e195493a5fee488929b3ec7a9ac05ee1800e", "file": "GoldenKeySociety.sol", "line": 1213, "has": "require(publicSale,"}
    found: GoldenKeySociety.sol lines 1213-1213 (the run's source cache): require(publicSale, "Golden Key Society :: Public Mint is Not Yet Active.");
- [skip] eip-spec: amended text: no address for an account with real code unless it vouches; EIP-7702 delegations are exempt; only its own code writes a vouch
    {"ref": "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"}
    found: a written record, not re-run
- [ok] signer-code: the signer key holds no code at the block
    {"code": "0x15f267001c5d5a2b092833695521839e86fff89a", "is": "empty"}
    found: empty, 0 bytes
- [ok] signer-nonce: the signer key has sent no transactions at the block
    {"nonce": "0x15f267001c5d5a2b092833695521839e86fff89a", "is": 0}
    found: 0
