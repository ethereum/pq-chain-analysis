---
id: marchanddeglace-5898d2ae-signer-upgrade-only
format: 2
title: GEL sale refuses its passes if its signer account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the purchase and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5898d2ae0745c8d09762bac50fd9f34a2a95a563'
  name: MarchandDeGlace
  code: verified
  code_url: https://etherscan.io/address/0x4a80d0726f91d8d8ca46da22dfa55049465f5d1a#code
  proxy_of: '0x4a80d0726f91d8d8ca46da22dfa55049465f5d1a'
  copies: 1
  upgradeable: 'yes'
  admin: '0x163407fda1a93941358c1bfda39a868599553b6d'
value:
  usd: 300
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Before reopening the sale, check that the signer account has no real code; if it has, upgrade to code with
  a new signer.
evidence_level: source
checks:
- id: ecdsa
  source: '0x4a80d0726f91d8d8ca46da22dfa55049465f5d1a'
  file: contracts/token_sale/functions/SignatureFunctions.sol
  line: 42
  has: return ECDSA.recover(_hash, _signature);
  says: a pass is recovered with OpenZeppelin ECDSA only
  for:
  - evidence-1
  - what
- id: cmpw
  source: '0x4a80d0726f91d8d8ca46da22dfa55049465f5d1a'
  file: contracts/token_sale/functions/SignatureFunctions.sol
  line: 13
  has: return _recover(_getWitness(true, _whale), _signature) == _signer;
  says: a whale pass counts only if its recovered signer equals the given signer
  for:
  - evidence-1
  - what
- id: cmpd
  source: '0x4a80d0726f91d8d8ca46da22dfa55049465f5d1a'
  file: contracts/token_sale/functions/SignatureFunctions.sol
  line: 28
  has: return _recover(_getWitness(false, _dolphin), _signature) == _signer;
  says: a dolphin pass counts only if its recovered signer equals the given signer
  for:
  - evidence-1
  - what
- id: buyw
  source: '0x4a80d0726f91d8d8ca46da22dfa55049465f5d1a'
  file: contracts/token_sale/MarchandDeGlace.sol
  line: 275
  has: _requireWhale(_signature, SIGNER);
  says: buyWhale requires a pass signed by SIGNER
  for:
  - evidence-1
  - what
- id: buyd
  source: '0x4a80d0726f91d8d8ca46da22dfa55049465f5d1a'
  file: contracts/token_sale/MarchandDeGlace.sol
  line: 314
  has: _requireDolphin(_signature, SIGNER);
  says: buyDolphin requires a pass signed by SIGNER
  for:
  - evidence-1
  - what
- id: immut
  source: '0x4a80d0726f91d8d8ca46da22dfa55049465f5d1a'
  file: contracts/token_sale/MarchandDeGlace.sol
  line: 120
  has: address public immutable SIGNER;
  says: the signer is an immutable of the implementation code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x5898d2ae0745c8d09762bac50fd9f34a2a95a563'
  fn: SIGNER()(address)
  is: '0x1af41728737f8bc40e9ea1a9e1a3b19f4db3bdf9'
  says: the signer key the proxy's code checks
  for:
  - what
- id: signercode
  code: '0x1af41728737f8bc40e9ea1a9e1a3b19f4db3bdf9'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: signernonce
  nonce: '0x1af41728737f8bc40e9ea1a9e1a3b19f4db3bdf9'
  is: 0
  says: the signer account has never sent a transaction
  for:
  - notes
- id: upgrade
  source: '0x5898d2ae0745c8d09762bac50fd9f34a2a95a563'
  file: solc_0.7/proxy/EIP173Proxy.sol
  lines:
  - 61
  - 63
  has: function upgradeTo(address newImplementation) external onlyOwner {
  says: the proxy's owner can replace the implementation, and with it SIGNER
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin
  call: '0x5898d2ae0745c8d09762bac50fd9f34a2a95a563'
  fn: owner()(address)
  is: '0x163407fda1a93941358c1bfda39a868599553b6d'
  says: the proxy's owner, which is also the sale's admin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: safe
  call: '0x163407fda1a93941358c1bfda39a868599553b6d'
  fn: getThreshold()(uint256)
  is: 3
  says: the owner is a Safe that needs 3 signatures
  for:
  - evidence-2
  - justification
- id: safeowners
  call: '0x163407fda1a93941358c1bfda39a868599553b6d'
  fn: getOwners()(address[])
  is:
  - '0x9d7694627fff8bc7dacc43f57a62c5a2485511ef'
  - '0x5be3e96cdc3a97628bd7308d3588b9a474f4a54d'
  - '0xa75e53ffb0534ec853bbc83109a5a397893f0324'
  - '0x691c2ef68e25e620fa6cade2728f6ae34f37aad2'
  - '0x6709e50b984026699bae5e2f936e1990c4969ff5'
  says: the Safe has five owners
  for:
  - notes
- id: safenonce
  call: '0x163407fda1a93941358c1bfda39a868599553b6d'
  fn: nonce()(uint256)
  is: 440
  says: the Safe has executed 440 transactions
  for:
  - notes
- id: open1
  call: '0x5898d2ae0745c8d09762bac50fd9f34a2a95a563'
  fn: isPoolOneOpen()(bool)
  is: false
  says: the whale window is closed at the block
  for:
  - what
- id: open2
  call: '0x5898d2ae0745c8d09762bac50fd9f34a2a95a563'
  fn: isPoolTwoOpen()(bool)
  is: false
  says: the dolphin window is closed at the block
  for:
  - what
- id: paused
  call: '0x5898d2ae0745c8d09762bac50fd9f34a2a95a563'
  fn: paused()(bool)
  is: false
  says: the sale is not paused
  for:
  - notes
- id: remaining
  call: '0x5898d2ae0745c8d09762bac50fd9f34a2a95a563'
  fn: getRemainingGel()(uint256)
  is: 2681
  says: GEL left to sell is 2,681 base units
  for:
  - what
- id: decimals
  call: '0x15b7c0c907e4c6b9adaaaabc300c08991d6cea05'
  fn: decimals()(uint8)
  is: 18
  says: GEL has 18 decimals, so 2,681 base units is almost nothing
  for:
  - what
- id: settime
  source: '0x4a80d0726f91d8d8ca46da22dfa55049465f5d1a'
  file: contracts/token_sale/MarchandDeGlace.sol
  lines:
  - 230
  - 235
  has: function setPhaseTwoEndTime(uint256 _poolTwoEndTime)
  says: the admin can move the sale windows (setPhaseOne/TwoStart/EndTime, onlyProxyAdmin)
  for:
  - action
  - evidence-2
  - what
- id: withdraweth
  source: '0x4a80d0726f91d8d8ca46da22dfa55049465f5d1a'
  file: contracts/token_sale/MarchandDeGlace.sol
  lines:
  - 249
  - 251
  has: _withdrawETH(_proxyAdmin(), address(this).balance);
  says: the ETH held goes only to the admin
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5898d2ae0745c8d09762bac50fd9f34a2a95a563'
  is: 166137707926700435
  says: the proxy holds 0.166 ETH
  for:
  - whose
- id: withdrawlocked
  source: '0x4a80d0726f91d8d8ca46da22dfa55049465f5d1a'
  file: contracts/token_sale/MarchandDeGlace.sol
  lines:
  - 347
  - 354
  has: _requireNotLocked(lockUpEndTime);
  says: whales withdraw locked GEL after the lock-up without a signature
  for:
  - notes
- id: lockup
  call: '0x5898d2ae0745c8d09762bac50fd9f34a2a95a563'
  fn: lockUpEndTime()(uint256)
  is: 1647284400
  says: the lock-up ended at 1,647,284,400, before the block's timestamp 1,794,969,479
  for:
  - notes
- id: buytx
  tx: '0x4cb3b4645fbfc4fd18a9cb9278fc494c59f8680978b50110035e33a1195045f5'
  to: '0x5898d2ae0745c8d09762bac50fd9f34a2a95a563'
  ok: true
  says: a buyWhale call (selector 0x41d3da87) to the proxy succeeded while the sale ran
  for:
  - notes
- id: "who-sends"
  source: "0x4a80d0726f91d8d8ca46da22dfa55049465f5d1a"
  file: "contracts/token_sale/MarchandDeGlace.sol"
  line: 276
  has: "_requireWhaleNeverBought(gelLockedByWhale[msg.sender]);"
  says: "buyWhale acts for its sender: buyers send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5898d2ae, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-16, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Marchand de Glace GEL sale proxy (implementation 0x4a80…5d1a): a buyer''s pass counts only if
    ECDSA recovers SIGNER, an immutable address in the implementation (0x1af4…bdf9, no code, nonce 0); only an upgrade
    by the owner, a live 3-of-5 Safe, can change it. Re-rated from LOW to INFORMATIONAL PQ-17 on the same root issue:
    passes stop only if the signer''s account takes real code; the sale is closed at the block with 2,681 base units
    of GEL left, which the Safe can reopen. Whales withdraw locked GEL without a signature. The refuter agreed;
    reader note: reopening sells nothing until GEL is sent in.'
- who: "reader-16"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyWhale/buyDolphin require ECDSA.recover == immutable SIGNER (MarchandDeGlace.sol:120,275,314); only the 3-of-5 Safe owner can upgradeTo or reset windows, all checks ok on node"
  claims: "3924451021769c9b2778d436d669e0d466fbe352aa1bfb05272516c8dd9120a2"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: INFORMATIONAL holds: only passes for a sale with closed windows stop; locked GEL withdraws without a signature; SIGNER is immutable, only a 3-of-5 Safe upgrade replaces it, so third-party."
  claims: "2a4b728c751a3d0723f158cb58deaea46741ef6519d73dc2c60b949e6e5f6852"
related: []
---

## What happens

This GEL sale sells only to buyers with a pass signed by one ECDSA key fixed in its code. If that key's account takes real code, every pass is refused until the admin Safe upgrades the proxy. Buyers cannot make it vouch; a 7702 delegation still works.

## Evidence

- [buyWhale and buyDolphin](https://etherscan.io/address/0x4a80d0726f91d8d8ca46da22dfa55049465f5d1a#code) require a pass whose ECDSA signer equals SIGNER, an immutable.
- The [owner](https://etherscan.io/address/0x163407fda1a93941358c1bfda39a868599553b6d), a 3-of-5 Safe, can upgrade the proxy and reset the sale windows.

## Reviewer notes

### Mechanism

The proxy (EIP-1967 implementation slot, owner in the hardhat-deploy admin slot) runs MarchandDeGlace. buyWhale and buyDolphin each call _requireWhale or _requireDolphin with SIGNER, an immutable set in the constructor; these rebuild the eth-signed hash of (type, msg.sender), recover it with OpenZeppelin ECDSA.recover and require the result to equal SIGNER. Under EIP-8151 a signer account with real code recovers nothing, ECDSA.recover reverts and every buy fails; an EIP-7702 delegation still recovers. SIGNER can change only by upgradeTo on the proxy, which only the owner, a Safe 1.3.0 with threshold 3 of 5 owners and nonce 440, can call. At the block the contract is not paused, both pool windows are closed, and GEL balance minus the locked total is 2,681 base units of an 18-decimal token. The owner can reset the windows with the onlyProxyAdmin setters, and GEL sent to the contract would make the sale buyable again. Whales withdraw their locked GEL with withdrawLockedGEL, which needs no signature; the lock-up ended. The 0.166 ETH held is withdrawable only to the owner by withdrawETH. A buyWhale transaction of the sale succeeded at block 13,218,860. Amended text: buyers need the key's signature and lose the purchase when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 or code-size path for a signer with code: _recover calls ECDSA.recover only (SignatureFunctions.sol line 42).
- Ruled out: A replaceable key: SIGNER is immutable (line 120) and no function writes it; only an upgrade by the owner Safe changes it.
- Ruled out: Key unset or already code: SIGNER() returns 0x1af41728737f8bc40e9ea1a9e1a3b19f4db3bdf9, an account with no code and nonce 0, presumed live.
- Ruled out: Path closed for good: both windows are closed and almost no GEL is left, but the owner Safe can reset the windows and GEL can be sent in, so the path is dormant, not closed.
- Ruled out: A direct path to buy without a pass: none; buyWhale and buyDolphin are the only buys. withdrawLockedGEL needs no signature and is not affected.
- Ruled out: A fixed gas amount: the recovery goes through Solidity's ecrecover in OpenZeppelin ECDSA, with no gas constant; the scanner found none.
- Ruled out: A signature checked later after another party acted on it: the pass is checked in the same call that uses it.
- Ruled out: Unused implementation: this address is the initialized proxy itself, with its own windows and balances.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
