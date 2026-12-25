---
id: rootchain-18c3a22f-signature-rechecked
format: 2
title: Plasma Cash exits of spent coins go unchallenged once the exiter has real code
status: confirmed
severity: CRITICAL
justification: 'An exiter that moves to real code voids the challenge of its spent coin, with no update path; nothing deposited.'
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-20
block: 26670000
contract:
  address: "0x18c3a22f94ceeea7eee9cbcdc75b12b1450c14bc"
  name: "RootChain"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x18c3a22f94ceeea7eee9cbcdc75b12b1450c14bc#code
  proxy_of:
  copies: 3
  family: '0x79a682b7e4b2aa9cf72f4427aac72939709f158a419f60c52137f1dabd9398ff'
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Do not use this contract for deposits; a new deployment needs challenges that do not rest on the exiter signing.
evidence_level: source
checks:
- id: after
  source: '0x18c3a22f94ceeea7eee9cbcdc75b12b1450c14bc'
  file: RootChain.sol
  lines:
  - 1119
  - 1121
  has: require(txData.hash.ecverify(signature, coins[slot].exit.owner), "Invalid signature");
  says: challengeAfter needs the exiting owner's signature on the spending transaction to recover to that owner
  for:
  - what
  - evidence-1
  - justification
  - action
- id: between
  source: '0x18c3a22f94ceeea7eee9cbcdc75b12b1450c14bc'
  file: RootChain.sol
  lines:
  - 1114
  - 1114
  has: require(txData.hash.ecverify(signature, coins[slot].exit.prevOwner), "Invalid signature");
  says: challengeBetween needs the previous owner's signature to recover to that owner
  for:
  - what
  - justification
- id: start
  source: '0x18c3a22f94ceeea7eee9cbcdc75b12b1450c14bc'
  file: RootChain.sol
  lines:
  - 802
  - 802
  has: require(msg.sender == exitingTxBytes.getOwner());
  says: a coin's owner starts its exit by a direct call
  for:
  - what
- id: ecrec
  source: '0x18c3a22f94ceeea7eee9cbcdc75b12b1450c14bc'
  file: RootChain.sol
  lines:
  - 283
  - 287
  has: return ecrecover(
  says: the signature check calls ecrecover and compares its result
  for:
  - justification
- id: coins
  call: '0x18c3a22f94ceeea7eee9cbcdc75b12b1450c14bc'
  fn: numCoins()(uint64)
  is: '0'
  says: no coin was ever deposited
  for:
  - what
  - evidence-2
- id: cblock
  call: '0x18c3a22f94ceeea7eee9cbcdc75b12b1450c14bc'
  fn: currentBlock()(uint256)
  is: '0'
  says: no plasma block was ever submitted
  for:
  - what
  - evidence-2
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
  - justification
- id: no-owner
  source: '0x18c3a22f94ceeea7eee9cbcdc75b12b1450c14bc'
  file: RootChain.sol
  line: 511
  has: 'contract RootChain is ERC721Receiver, ERC20Receiver {'
  says: RootChain has no owner or upgrade role; only the separate validator manager is ownable
  for:
  - justification
  - notes
- id: vmc-fixed
  source: '0x18c3a22f94ceeea7eee9cbcdc75b12b1450c14bc'
  file: RootChain.sol
  lines:
  - 715
  - 717
  has: vmc = _vmc;
  says: the validator manager is fixed at construction
  for:
  - justification
  - notes
- id: vmc-powers
  source: '0x18c3a22f94ceeea7eee9cbcdc75b12b1450c14bc'
  file: RootChain.sol
  lines:
  - 1458
  - 1464
  has: 'function toggleToken(address _token) public {'
  says: the validator manager's owner can only toggle validators and tokens, not the challenge logic
  for:
  - justification
  - notes
- id: code-self
  code: '0x18c3a22f94ceeea7eee9cbcdc75b12b1450c14bc'
  is: contract
  bytes: 16627
  says: the address runs the RootChain code itself, not an implementation behind a proxy
  for:
  - what
  - notes
- id: deploy
  tx: '0x0458b04fcc9dc54cdaeb1503b098dd0c7ece03ff0585e91526afde6b2fd5b886'
  ok: true
  says: the root chain was deployed in October 2018
  for:
  - notes
sources:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
- who: "parithosh:01a25f3a-cd7a (Zhipu GLM), #3512's verified-source name search at block 26,650,000"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29386-1b34-73f0-96b8-db0a57414007, Amazon Ergo"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The challenge checks recover the exiter's or previous owner's signature; RootChain has no owner or upgrade path and the validator manager only toggles validators and tokens, so a migrated signer voids the challenge with nobody able to fix it. The address runs the code itself and has no coins or blocks."
  claims: "a7b7c859118c4102e3040a0f50a68438023dde7902dc32d03f84ad7f31f6586f"
- who: "skylenet:T-01a29386-1b34-73f0-96b8-db0a57414007, Amazon Ergo"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The challenge checks recover the exiter's or previous owner's signature; RootChain has no owner or upgrade path and the validator manager only toggles validators and tokens, so a migrated signer voids the challenge with nobody able to fix it. The address runs the code itself and has no coins or blocks."
  claims: "297d0b73f15a23171d17ba11e43606d0f72d917768eadb886a12bae8ae1243d4"
related:
- rootchain-2564e6f9-signature-rechecked
- rootchain-79cef9d4-signature-rechecked
---

## What happens

A Plasma Cash root chain: a coin's exit is stopped by a challenge showing a later spend, which must recover to the exiter. An exiter whose account has real code voids that challenge and takes a coin it spent. Unused: no coin and no block.

## Evidence

- [challengeAfter](https://etherscan.io/address/0x18c3a22f94ceeea7eee9cbcdc75b12b1450c14bc#code) succeeds only if the spending transaction's signature recovers to the exiting owner.
- The [contract](https://etherscan.io/address/0x18c3a22f94ceeea7eee9cbcdc75b12b1450c14bc#code) has no deposited coin and no submitted plasma block.

## Reviewer notes

### Mechanism

startExit (line 792) lets the owner of a coin's latest transaction exit it with a 0.1 ETH bond. challengeAfter (lines 1078-1089, check at 1119-1125) cancels the exit with a later transaction spending the coin, which must recover to the exit's owner; challengeBetween (1066-1076, check at 1097-1117) needs the previous owner's signature; challengeBefore and respondChallengeBefore check the signatures of the transactions they cite. recover (lines 264-288) calls ecrecover. Under EIP-8151 an exiter whose account has real code recovers to nothing, so the challenges against its exit fail and a spent coin exits; the signer gains, the coin's later owner loses. Only the exiter's own code could vouch. Blocks are submitted by validators that the ValidatorManagerContract's owner toggles, by sender.

### Checks

- Ruled out: taking the exit back without migrating: while the exiter's key signs as today, challengeAfter recovers it and slashes the bond.
- Ruled out: update path: RootChain has no owner or upgrade role; its validator manager is fixed at construction, and the manager's owner can only toggle validators and tokens (RootChain.sol 511, 715-717, 1458-1464).
- In use: the address runs the RootChain code itself (16,627 bytes), not an implementation behind a proxy; its deployment transaction is from October 2018, and no coin and no block has ever been recorded.
- Header facts: this address alone, at block 26,670,000; 3 addresses run this code.
- eth_getCode at block 26,670,000: 16,627 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,670,000: no answer
- Sourcify/Blockscout/Routescan for 0x18c3a22f94ceeea7eee9cbcdc75b12b1450c14bc: verified, name RootChain
- value at block 26,670,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-20: confirmed by skylenet; tools/copies.py reads the same code at all three addresses at the block, so each card carries the family and copies 3.
- 2026-12-20: scaffolded by tools/new_finding.py at block 26670000; judgment written from the verified source and checks re-read at the block.
