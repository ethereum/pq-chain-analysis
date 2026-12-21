---
id: mtokenmain-448a838f-signed-shortcut-lost
format: 2
title: MAGm permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit fails only once a holder's account takes real code; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x448a838f6ff02cbb72860ffe52f973be585114b2'
  name: MTokenMain
  code: verified
  code_url: https://etherscan.io/address/0x3284d4e1d51b64e0930cd48170a29981614176bb#code
  proxy_of: '0x3284d4e1d51b64e0930cd48170a29981614176bb'
  copies: 1
  upgradeable: 'yes'
  admin: '0x0777d389bcf05bf197f0411d0957663b720e92c1'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code, and that they can call approve directly.
evidence_level: source
checks:
- id: recover
  source: '0x3284d4e1d51b64e0930cd48170a29981614176bb'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: owner-match
  source: '0x3284d4e1d51b64e0930cd48170a29981614176bb'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 65
  - 69
  has: if (signer != owner) { revert ERC2612InvalidSigner(signer, owner); } _approve(owner, spender, value);
  says: permit reverts unless the recovered address is the owner named in the call, then sets that owner's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-body
  source: '0x3284d4e1d51b64e0930cd48170a29981614176bb'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 55
  - 70
  has: ) public virtual { if (block.timestamp > deadline) { revert ERC2612ExpiredSignature(deadline); } bytes32
    structHash = keccak256(abi.encode(PERMIT_TYPEHASH, owner, spender, value, _useNonce(owner), deadline)); bytes32
    hash = _hashTypedDataV4(structHash); address signer = ECDSA.recover(hash, v, r, s); if (signer != owner) { revert
    ERC2612InvalidSigner(signer, owner); } _approve(owner, spender, value); }
  says: the whole of permit is a deadline check, the owner's nonce, the recovery, the owner comparison and the approval
  for:
  - what
- id: ecrecover
  source: '0x3284d4e1d51b64e0930cd48170a29981614176bb'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover uses the ecrecover precompile
  for:
  - what
- id: approve
  source: '0x3284d4e1d51b64e0930cd48170a29981614176bb'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 143
  - 147
  has: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender();
    _approve(owner, spender, value); return true; }
  says: approve sets the caller's own allowance with no signature and no other condition
  for:
  - action
  - evidence-2
  - justification
  - what
- id: blocked
  source: '0x3284d4e1d51b64e0930cd48170a29981614176bb'
  file: contracts/MToken.sol
  lines:
  - 429
  - 439
  has: ) public virtual override onlyNotBlocked returns (bool) { if (_recipient == address(this)) { revert TransferToContract();
    } _checkBlocked(_sender);
  says: transferFrom reverts when the spender or the holder is on the block list
  for:
  - notes
- id: forced
  source: '0x3284d4e1d51b64e0930cd48170a29981614176bb'
  file: contracts/MToken.sol
  lines:
  - 455
  - 464
  has: ) external onlyOwner { _transfer(_from, _to, _value);
  says: the owner can move any holder's tokens with forcedTransfer, without a signature or an allowance
  for:
  - notes
- id: mint
  source: '0x3284d4e1d51b64e0930cd48170a29981614176bb'
  file: contracts/MToken.sol
  line: 399
  has: _mint(receiver, amount);
  says: the operator mints tokens to a receiver, whose balance they become
  for:
  - whose
- id: decimals
  source: '0x3284d4e1d51b64e0930cd48170a29981614176bb'
  file: contracts/MToken.sol
  lines:
  - 221
  - 223
  has: function decimals() public pure override returns (uint8) { return 9; }
  says: the token has 9 decimals
  for:
  - whose
- id: domain
  source: '0x3284d4e1d51b64e0930cd48170a29981614176bb'
  file: contracts/MToken.sol
  line: 197
  has: __ERC20Permit_init(symbol);
  says: the permit's EIP-712 domain name is the token's symbol, set at initialization
  for:
  - notes
- id: upgrade-request
  source: '0x3284d4e1d51b64e0930cd48170a29981614176bb'
  file: contracts/DelayedUpgradeable.sol
  lines:
  - 23
  - 32
  has: ) public onlyOwner { _checkZeroAddress(_newImplementation); nextImplementation = _newImplementation;
  says: only the owner can request an upgrade, which starts the stored delay
  for:
  - notes
- id: upgrade-run
  source: '0x3284d4e1d51b64e0930cd48170a29981614176bb'
  file: contracts/DelayedUpgradeable.sol
  lines:
  - 45
  - 57
  has: if (et == 0 || et > block.timestamp) { revert TooEarlyToUpgradeToAndCall(); }
  says: upgradeToAndCall runs only the requested upgrade, after its delay
  for:
  - notes
- id: upgrade-auth
  source: '0x3284d4e1d51b64e0930cd48170a29981614176bb'
  file: contracts/DelayedUpgradeable.sol
  lines:
  - 55
  - 57
  has: function _authorizeUpgrade( address newImplementation ) internal override onlyOwner {}
  says: only the owner may authorise an upgrade of the code
  for:
  - notes
- id: proxy
  source: '0x448a838f6ff02cbb72860ffe52f973be585114b2'
  file: '@openzeppelin/contracts/proxy/ERC1967/ERC1967Proxy.sol'
  lines:
  - 37
  - 39
  has: return ERC1967Utils.getImplementation();
  says: the address is an ERC-1967 proxy that runs the implementation its storage names
  for:
  - evidence-3
- id: impl
  storage: '0x448a838f6ff02cbb72860ffe52f973be585114b2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000003284d4e1d51b64e0930cd48170a29981614176bb'
  says: the address runs the MTokenMain implementation
  for:
  - evidence-3
  - what
- id: name
  call: '0x448a838f6ff02cbb72860ffe52f973be585114b2'
  fn: name()(string)
  is: MAGm
  says: the token at this address is initialized and named MAGm
  for:
  - what
- id: supply
  call: '0x448a838f6ff02cbb72860ffe52f973be585114b2'
  fn: totalSupply()(uint256)
  is: '999440015827'
  says: 999.440015827 MAGm (9 decimals) are in circulation at the block
  for:
  - whose
- id: owner
  call: '0x448a838f6ff02cbb72860ffe52f973be585114b2'
  fn: owner()(address)
  is: '0x0777d389bcf05bf197f0411d0957663b720e92c1'
  says: the token's owner at the block, the caller its upgrade functions require
  for:
  - notes
- id: no-1271
  bytecode: '0x3284d4e1d51b64e0930cd48170a29981614176bb'
  has: 1626ba7e
  absent: true
  says: the implementation's code does not hold the ERC-1271 selector
  for:
  - notes
- id: no-1271-shifted
  bytecode: '0x3284d4e1d51b64e0930cd48170a29981614176bb'
  has: 0b135d3f
  absent: true
  says: the implementation's code does not hold the shifted ERC-1271 selector either
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-448a838f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MAGm token proxy running MTokenMain: permit is OpenZeppelin 5.4''s, ECDSA only, and must recover
    to the holder; approve by a direct call stays, and permit has no pause, cap or block-list check, so the path
    is live at the block. PQ-19 INFORMATIONAL: a holder loses permit only by moving its own account to real code.
    Fix: tell holders to call approve directly. No correction by the reader. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and must equal the owner (ERC20PermitUpgradeable 64-69), approve stays (143-147); no ERC-1271 in source or code; path stated live: no pause or cap on permit"
  claims: "22c3a8d57b4342c09a9c5ba770b6c3edaed44c38222ae71a83c1ce1838970c0d"
related: []
---

## What happens

The MAGm token lets a holder approve a spender with an ECDSA-signed permit that must recover to that holder. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. That holder can still call approve directly. Permit has no pause or cap and is open at the block.

## Evidence

- [permit](https://etherscan.io/address/0x3284d4e1d51b64e0930cd48170a29981614176bb#code) recovers the signer with ECDSA and reverts unless it is the owner named in the call, then sets the allowance.
- [approve](https://etherscan.io/address/0x3284d4e1d51b64e0930cd48170a29981614176bb#code) sets the caller's own allowance with no signature.
- [This address](https://etherscan.io/address/0x448a838f6ff02cbb72860ffe52f973be585114b2) is the proxy that runs this code and keeps the token's balances and allowances.

## Reviewer notes

### Mechanism

The address is an ERC1967Proxy with no admin functions of its own; it runs MTokenMain, a UUPS implementation. permit is OpenZeppelin 5.4's ERC20PermitUpgradeable (lines 47-70), not overridden: it checks the deadline, builds the EIP-712 hash with the owner's nonce, calls ECDSA.recover (line 64), which calls the ecrecover precompile (ECDSA.sol line 148), reverts unless the recovered address equals owner (line 65), then calls _approve. There is no ERC-1271 branch. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so its permit reverts; approve (ERC20Upgradeable lines 143-147) sets the caller's allowance directly. Neither function reads the block list, which transfer and transferFrom check (MToken.sol lines 418-439). The EIP-712 domain name is the symbol given at initialization (MToken.sol line 197). Upgrades: the owner requests one (DelayedUpgradeable lines 23-32) and upgradeToAndCall runs it after the stored delay (lines 34-57). At the block the proxy's implementation slot names 0x3284d4e1d51b64e0930cd48170a29981614176bb, the token is named MAGm, 999.440015827 tokens (9 decimals) are in circulation and the owner is 0x0777d389bcf05bf197f0411d0957663b720e92c1.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: permit calls ECDSA.recover directly (lines 64-69), not SignatureChecker; the source has no isValidSignature and the implementation's code holds neither 1626ba7e nor 0b135d3f.
- Ruled out: a guard that closes permit: the function has only the deadline of the call and the owner's nonce (lines 55-70); MToken overrides neither permit nor approve and has no pause.
- Ruled out: the block list closing one path alone: it is checked in transfer and transferFrom, not in permit or approve.
- Ruled out: an owner path for the same act: forcedTransfer (MToken.sol lines 455-464) moves a holder's tokens, but it is the owner's and sets no allowance.
- Ruled out: an unused implementation: this address is the proxy that holds the token's name and supply; the implementation's own row was removed as never initialized.
- Ruled out: a rated issue: nothing fails with nobody migrating (the recovery is Solidity's ecrecover, which fixes no gas amount), and a permit is checked in the call that uses it.
- Ruled out: cross-chain sends: ccSendToken burns for a sender that the messenger names; the messenger is another contract and is not judged here.
- Ruled out: the quantum exposure of ECDSA permits is a first-study matter and not this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
