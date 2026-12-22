---
id: fractal-add46a0a-fixed-signer
format: 2
title: Fractal voucher mint stops if its fixed admin signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the key is fixed and buyers cannot make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xadd46a0a126e3d6c1133c48ffeaecbb3f9edbe63'
  name: Fractal
  code: verified
  code_url: https://etherscan.io/address/0xadd46a0a126e3d6c1133c48ffeaecbb3f9edbe63#code
  copies: 1
  upgradeable: 'no'
  admin: none
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code (an EOA or EIP-7702 delegation); no function replaces the key.
evidence_level: source
checks:
- id: admin-key
  source: '0xadd46a0a126e3d6c1133c48ffeaecbb3f9edbe63'
  file: fractals.sol
  line: 2135
  has: return messageHash.recover(_signature) == 0xe2BB689629B990B35af2D15DF43E908CaD3f6D30;
  says: matchSignerAdmin compares the recovered signer with an admin address written in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pure
  source: '0xadd46a0a126e3d6c1133c48ffeaecbb3f9edbe63'
  file: fractals.sol
  line: 2134
  has: function matchSignerAdmin(bytes32 messageHash, bytes memory _signature) public pure returns (bool) {
  says: matchSignerAdmin is pure, so the compared admin address is a constant in the code, not a storage value
  for:
  - action
  - evidence-1
  - justification
  - what
- id: admin-in-code
  bytecode: '0xadd46a0a126e3d6c1133c48ffeaecbb3f9edbe63'
  has: e2bb689629b990b35af2d15df43e908cad3f6d30
  says: the admin address is embedded in the deployed runtime code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xadd46a0a126e3d6c1133c48ffeaecbb3f9edbe63'
  file: fractals.sol
  line: 1794
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is recovered with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: recover-zero
  source: '0xadd46a0a126e3d6c1133c48ffeaecbb3f9edbe63'
  file: fractals.sol
  lines:
  - 1794
  - 1796
  has: return (address(0), RecoverError.InvalidSignature);
  says: when ecrecover returns no address, the library treats the signature as invalid
  for:
  - action
  - justification
  - what
- id: throw
  source: '0xadd46a0a126e3d6c1133c48ffeaecbb3f9edbe63'
  file: fractals.sol
  line: 1648
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid recovery reverts the call
  for:
  - what
- id: privmint
  source: '0xadd46a0a126e3d6c1133c48ffeaecbb3f9edbe63'
  file: fractals.sol
  lines:
  - 2138
  - 2147
  has: require(matchSignerAdmin(signTransaction(hash), _signature), "Signature mismatch");
  says: privMint requires the voucher to match the admin signer and reverts otherwise
  for:
  - evidence-1
  - justification
  - what
- id: sender
  source: '0xadd46a0a126e3d6c1133c48ffeaecbb3f9edbe63'
  file: fractals.sol
  line: 2140
  has: address dearestFractalOwner = _msgSender();
  says: the voucher mint credits the caller
  for:
  - justification
  - what
- id: to-caller
  source: '0xadd46a0a126e3d6c1133c48ffeaecbb3f9edbe63'
  file: fractals.sol
  line: 2146
  has: mintX(dearestFractalOwner, amount);
  says: privMint mints the tokens to the caller
  for:
  - what
- id: pay
  source: '0xadd46a0a126e3d6c1133c48ffeaecbb3f9edbe63'
  file: fractals.sol
  line: 2142
  has: require(msg.value >= fractalPrice.mul(amount), "Not enuf moulah! NGMI");
  says: the caller pays the mint price in the same call
  for:
  - what
- id: price
  call: '0xadd46a0a126e3d6c1133c48ffeaecbb3f9edbe63'
  fn: fractalPrice()(uint256)
  is: 30000000000000000
  says: the price is 0.03 ETH per token
  for:
  - what
- id: cap
  source: '0xadd46a0a126e3d6c1133c48ffeaecbb3f9edbe63'
  file: fractals.sol
  line: 2141
  has: require(total + amount <= maxFractals, "Not that many fractals left!");
  says: the voucher mint stops at the supply cap
  for:
  - evidence-2
  - what
- id: max-supply
  call: '0xadd46a0a126e3d6c1133c48ffeaecbb3f9edbe63'
  fn: maxFractals()(uint256)
  is: 4333
  says: the supply cap is 4,333
  for:
  - evidence-2
  - what
- id: supply
  call: '0xadd46a0a126e3d6c1133c48ffeaecbb3f9edbe63'
  fn: totalSupply()(uint256)
  is: 356
  says: 356 tokens are minted at the block
  for:
  - evidence-2
  - what
- id: publicsale
  call: '0xadd46a0a126e3d6c1133c48ffeaecbb3f9edbe63'
  fn: publicSale()(uint256)
  is: 0
  says: the public sale switch is off at the block
  for:
  - evidence-2
  - what
- id: mint-gate
  source: '0xadd46a0a126e3d6c1133c48ffeaecbb3f9edbe63'
  file: fractals.sol
  line: 2154
  has: require(publicSale > 0, "Public sale disabled!");
  says: the public sale switch gates mint, not the voucher mint
  for:
  - what
- id: reaches
  call: '0xadd46a0a126e3d6c1133c48ffeaecbb3f9edbe63'
  fn: privMint(uint256,uint256,bytes)
  args:
  - 0
  - 0
  - '0x4cb3ecf2f817dee5f0f676740d3344d55f7ccaa7f6b84e0248980eb87114f6e3122de6fa52618fd920e6a5562634fc1d32f2f07d42749d17b8fbeb25fd0701e11c'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: Signature mismatch
  says: with the public sale off, a call from another account reaches the signer check and fails only there
  for:
  - evidence-2
  - justification
  - what
- id: other-key
  call: '0xadd46a0a126e3d6c1133c48ffeaecbb3f9edbe63'
  fn: matchSignerAdmin(bytes32,bytes)(bool)
  args:
  - '0xad3228b676f7d3cd4284a5443f17f1962b36e491b30a40b2405849e597ba5fb5'
  - '0x4cb3ecf2f817dee5f0f676740d3344d55f7ccaa7f6b84e0248980eb87114f6e3122de6fa52618fd920e6a5562634fc1d32f2f07d42749d17b8fbeb25fd0701e11c'
  is: false
  says: a valid signature from another key does not match the admin address
  for:
  - what
- id: owner
  call: '0xadd46a0a126e3d6c1133c48ffeaecbb3f9edbe63'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the owner is renounced at the block
  for:
  - admin
  - evidence-2
  - what
- id: onlyowner
  source: '0xadd46a0a126e3d6c1133c48ffeaecbb3f9edbe63'
  file: fractals.sol
  line: 414
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner functions require the caller to equal the owner
  for:
  - admin
  - what
- id: renounce
  source: '0xadd46a0a126e3d6c1133c48ffeaecbb3f9edbe63'
  file: fractals.sol
  line: 426
  has: _setOwner(address(0));
  says: renounceOwnership sets the owner to zero
  for:
  - admin
  - what
- id: owner-set
  source: '0xadd46a0a126e3d6c1133c48ffeaecbb3f9edbe63'
  file: fractals.sol
  line: 434
  has: 'require(newOwner != address(0), "Ownable: new owner is the zero address");'
  says: ownership cannot be transferred to the zero address, so zero means renounced
  for:
  - notes
- id: setpublic
  source: '0xadd46a0a126e3d6c1133c48ffeaecbb3f9edbe63'
  file: fractals.sol
  line: 2167
  has: function setPublicState(uint stateValue) public onlyOwner {
  says: only the owner can change the public sale switch
  for:
  - what
- id: admin-code
  code: '0xe2bb689629b990b35af2d15df43e908cad3f6d30'
  is: empty
  says: the admin signer account has no code at the block
  for:
  - action
  - evidence-2
  - evidence-3
  - what
- id: admin-nonce
  nonce: '0xe2bb689629b990b35af2d15df43e908cad3f6d30'
  is: 0
  says: the admin signer has sent no transaction at the block
  for:
  - evidence-3
- id: no-1271
  selector: '0xadd46a0a126e3d6c1133c48ffeaecbb3f9edbe63'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 function
  for:
  - notes
- id: no-setter
  selector: '0xadd46a0a126e3d6c1133c48ffeaecbb3f9edbe63'
  fn: setSigner(address)
  absent: true
  says: the contract has no setSigner function
  for:
  - action
  - evidence-1
- id: no-upgrade
  selector: '0xadd46a0a126e3d6c1133c48ffeaecbb3f9edbe63'
  fn: upgradeTo(address)
  absent: true
  says: the contract has no upgradeTo function
  for:
  - action
  - evidence-1
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xadd46a0a126e3d6c1133c48ffeaecbb3f9edbe63'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: meta-verify
  source: '0xadd46a0a126e3d6c1133c48ffeaecbb3f9edbe63'
  file: fractals.sol
  lines:
  - 2045
  - 2061
  has: 'require(signer != address(0), "NativeMetaTransaction: INVALID_SIGNER");'
  says: the meta-transaction path recovers the user's own signature and compares it with the user address
  for:
  - notes
- id: meta-selfcall
  source: '0xadd46a0a126e3d6c1133c48ffeaecbb3f9edbe63'
  file: fractals.sol
  line: 2017
  has: (bool success, bytes memory returnData) = address(this).call(
  says: executeMetaTransaction makes a self-call without value
  for:
  - notes
- id: withdraw
  source: '0xadd46a0a126e3d6c1133c48ffeaecbb3f9edbe63'
  file: fractals.sol
  line: 2180
  has: function withdrawAll() public onlyOwner {
  says: only the owner can withdraw the contract's ETH
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-add46a0a, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-198, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Fractal (verified, not a proxy): privMint recovers the voucher with ECDSA and requires it to equal
    the admin address hardcoded in matchSignerAdmin (no setter or upgrade, no ERC-1271), then mints to the caller.
    PQ-17 fixed-signer, INFORMATIONAL, impact liveness, unfixed: third-party, whose users: buyers submit the admin''s
    vouchers and pay, so they cannot make the admin key vouch; if that account takes real code the empty recovery
    fails and the voucher mint stops. The voucher mint is live at the block (356 of 4,333 minted, no sale switch,
    admin account has no code and nonce 0); the public mint is closed because the owner is renounced. The meta-tx
    path checks the user''s own signature and is a separate signed-shortcut notice. Refuter agreed with no objection;
    no correction by the reader.'
- who: "reader-198"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Voucher mint checks ecrecover against an admin address fixed in the code; buyers send the voucher and cannot make it vouch; the mint is open at the block; checks pass."
  claims: "b0939531db6b68b333db06c53f59419857eb4f154b4862ba58599f37daf51c7d"
related: []
---

## What happens

The collection mints to a caller who pays with a signed voucher from one admin key fixed in the code. The voucher mint is open; public sale is off and the owner renounced. If the key's account takes real code, recovery fails and the mint reverts; buyers submit the voucher and cannot make it vouch.

## Evidence

- [The verified source](https://etherscan.io/address/0xadd46a0a126e3d6c1133c48ffeaecbb3f9edbe63#code) recovers each voucher with ECDSA and compares it with an admin address fixed in the code; no function replaces it.
- [The collection](https://etherscan.io/address/0xadd46a0a126e3d6c1133c48ffeaecbb3f9edbe63) has 356 of 4,333 tokens minted at the block; the public sale is off, the owner renounced, and the voucher mint is open.
- [The admin account](https://etherscan.io/address/0xe2bb689629b990b35af2d15df43e908cad3f6d30) has no code and has sent no transaction at the block.

## Reviewer notes

### Mechanism

matchSignerAdmin (lines 2134-2136) is pure: it recovers the signer with ECDSA (ecrecover, line 1794) and compares it with the constant 0xe2BB689629B990B35af2D15DF43E908CaD3f6D30 (line 2135), embedded in the code; no function writes a signer. privMint (lines 2138-2148) is public payable: it checks totalSupply() + amount <= maxFractals (4333, line 2141), msg.value >= fractalPrice * amount (line 2142, 0.03 ether each), minted[hash] == 0 (line 2144) and matchSignerAdmin(signTransaction(hash), signature) (line 2145), mints to _msgSender() (line 2146) and marks the voucher used (line 2147). Under EIP-8151 ecrecover returns no address for an account with real code; tryRecover reads zero as InvalidSignature (lines 1794-1796) and recover reverts (line 1648), so privMint reverts. At the block: admin no code, nonce 0; totalSupply 356 of 4333; publicSale 0 (gates only mint, line 2154); owner() zero, so onlyOwner functions cannot run and mint() is closed for good; privMint has no sale switch and is open. Buyers send privMint with the voucher; privMint never calls the signer's account, so the signer's code cannot vouch in their transaction: buyers lose the mint, not the signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: matchSignerAdmin calls ECDSA.recover only (line 2135); no isValidSignature function exists (no-1271).
- Ruled out: a way to replace the signer: the admin address is a literal in a pure function and in the runtime code; not a proxy, no upgrade function (no-upgrade), no setSigner (no-setter).
- Ruled out: a closed path: totalSupply 356 against the 4,333 cap; publicSale gates only mint (mint-gate), not privMint; admin account no code, nonce 0; a call reaches the signer check with the sale off, reverting only with Signature mismatch (reaches).
- Ruled out: the owner re-enabling the sale: owner() is zero (owner, renounce, owner-set), and setPublicState is onlyOwner (setpublic, onlyowner).
- Ruled out: a rated signature-rechecked issue: the voucher is checked in the same call that pays and mints; nothing shows a buyer acted on it beforehand, so this stays a notice.
- Ruled out: the meta-transaction path: executeMetaTransaction (lines 1989-2023) recovers the user's own signature against userAddress (meta-verify) and self-calls as that user (meta-selfcall); it is a separate signed-shortcut notice, and its value-less self-call (line 2017) fails the price check (line 2142) for a paid mint.
- Ruled out: funds locked: the ETH balance is zero at the block (eth) and each caller pays the price in the same call (pay); withdrawAll is onlyOwner (withdraw) and the owner is renounced.
- Ruled out: another signer path: matchSignerAdmin is called only by privMint (line 2145); the only other ecrecover is the meta-transaction verify (line 2055).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
