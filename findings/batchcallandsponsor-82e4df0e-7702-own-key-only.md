---
id: batchcallandsponsor-82e4df0e-7702-own-key-only
format: 2
title: BatchCallAndSponsor account's signatures stop if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x82e4df0e3963a1076c0465066f003a10a76d66fc'
  name: BatchCallAndSponsor
  code: verified
  code_url: https://etherscan.io/address/0xda1333d76a1b9883022513c089a0ca84043cf079#code
  copies: 6
  family: '0xe6e1738aeeb555b7b1391ab4b69909c2d5af773034a934ef057fce419bccbcdf'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: source
checks:
- id: deleg
  code: '0x82e4df0e3963a1076c0465066f003a10a76d66fc'
  is: delegation
  target: '0xda1333d76a1b9883022513c089a0ca84043cf079'
  says: the account's code is an EIP-7702 delegation to 0xda1333d7
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x82e4df0e3963a1076c0465066f003a10a76d66fc'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: lnonce
  call: '0x82e4df0e3963a1076c0465066f003a10a76d66fc'
  fn: nonce()(uint256)
  is: '1'
  says: 'the logic''s batch nonce at this account is 1: one batch has run'
  for:
  - evidence-3
- id: nonce
  nonce: '0x82e4df0e3963a1076c0465066f003a10a76d66fc'
  is: 7
  says: the account's transaction count is 7 at the block
  for:
  - notes
- id: nonce90
  nonce: '0x82e4df0e3963a1076c0465066f003a10a76d66fc'
  is: 7
  at: 25791000
  says: it was already 7 at the start of the 90 days to the block
  for:
  - notes
- id: name
  source: '0xda1333d76a1b9883022513c089a0ca84043cf079'
  file: contracts/BatchCallAndSponsor.sol
  line: 20
  has: contract BatchCallAndSponsor {
  says: the verified logic is BatchCallAndSponsor
  for:
  - name
  - what
- id: rec
  source: '0xda1333d76a1b9883022513c089a0ca84043cf079'
  file: contracts/BatchCallAndSponsor.sol
  line: 57
  has: address recovered = ECDSA.recover(ethSignedMessageHash, signature);
  says: the signed batch recovers its signer with ECDSA
  for:
  - evidence-1
  - what
- id: own
  source: '0xda1333d76a1b9883022513c089a0ca84043cf079'
  file: contracts/BatchCallAndSponsor.sol
  line: 58
  has: require(recovered == address(this), "Invalid signature");
  says: the recovered signer must be the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self
  source: '0xda1333d76a1b9883022513c089a0ca84043cf079'
  file: contracts/BatchCallAndSponsor.sol
  line: 70
  has: require(msg.sender == address(this), "Invalid authority");
  says: the unsigned batch is closed to callers other than the account
  for:
  - action
  - evidence-2
  - what
- id: allgas
  source: '0xda1333d76a1b9883022513c089a0ca84043cf079'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses the ecrecover builtin with all gas
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-82e4df0e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An account delegated by EIP-7702 to BatchCallAndSponsor: it runs a batch only on a signature
    that recovers to the account itself, or on its own call; as real code it could run none (PQ-20), re-rated from
    the old LOW to INFORMATIONAL. It holds no ETH and no priced token at the block, so impact liveness. The refuter
    agreed.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only the own key gates both batches: recover must equal address(this) (BatchCallAndSponsor.sol:58), the unsigned one needs msg.sender == this (:70); the node shows the delegation and 0 ETH"
  claims: "16a3f3307919dad205c572264d56323adf08a9e057890461d53f0e39faac9878"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 6, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "957327dd43d3074f3e2a3d5fd920a11b590d24522a35620f6605d8b44faeac25"
related: []
---

## What happens

This account runs BatchCallAndSponsor through an EIP-7702 delegation, which keeps working. A batch runs only with a signature that recovers to the account itself, or when it calls itself. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [verified logic](https://etherscan.io/address/0xda1333d76a1b9883022513c089a0ca84043cf079#code) runs a signed batch only when ECDSA recovers the account's own address.
- Its [unsigned batch](https://etherscan.io/address/0xda1333d76a1b9883022513c089a0ca84043cf079#code) runs only when the account calls itself.
- The [account](https://etherscan.io/address/0x82e4df0e3963a1076c0465066f003a10a76d66fc) delegates to this logic, has run one batch through it and holds 0 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to BatchCallAndSponsor 0xda1333d76a1b9883022513c089a0ca84043cf079 (verified). execute(calls, signature) hashes the calls with the logic's nonce and requires ECDSA.recover of the result to equal address(this) (lines 57-58). execute(calls) requires msg.sender == address(this) (line 70): the account's own transaction. The logic stores only a nonce: no owner, stored key, module or ERC-1271 path stands beside the own key. ETH leaves only through the batch's call{value} with all gas (line 94). As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it and EIP-3607 would stop it sending, so no batch could run. It holds 0 ETH and no priced token at the block, so the loss is its signatures.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 accounts delegate to this code.
- Ruled out: another key, owner or ERC-1271 path: the logic keeps only a nonce and compares with address(this) only (lines 24, 57-58, 70).
- Ruled out: breaks-by-itself: OpenZeppelin ECDSA calls the ecrecover builtin with all gas (ECDSA.sol line 148); no fixed gas.
- Ruled out: a direct path for a migrated account: the unsigned batch needs msg.sender == address(this), which an account with real code cannot send (EIP-3607).
- Ruled out: activity: the account's nonce is 7 both at block 25,791,000 and at the block, so it sent no transaction in the 90 days; the logic's nonce of 1 shows one batch ran here earlier. Dormant, but the holder's key is live, so the notice stands.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 7 -> 6, every account on the delegate at block 26,438,999 (#3670).
