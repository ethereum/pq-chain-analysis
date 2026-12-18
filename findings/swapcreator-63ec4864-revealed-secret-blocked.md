---
id: swapcreator-63ec4864-revealed-secret-blocked
format: 2
title: Whoever sees a revealed swap secret can block this copy's claim for good
status: candidate
severity: MEDIUM
justification: A blocked claim leaves the deposit to its owner; its one swap so far was a test between two linked accounts.
category: voided-by-migration
pattern: PQ-35
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x63ec48649150b01e015bc65008369ffac845747a"
  name: "SwapCreator"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x63ec48649150b01e015bc65008369ffac845747a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Stop new swaps on this contract before EIP-8151 activates, and check claim and refund secrets without ecrecover in a new one.
evidence_level: source
checks:
- id: mulverify
  source: "0x63ec48649150b01e015bc65008369ffac845747a"
  file: Secp256k1.sol
  lines: [16, 19]
  has: "address qRes = ecrecover(0, 27, bytes32(gx), bytes32(mulmod(scalar, gx, m)));"
  says: a secret is checked by computing the address of secret times G with ecrecover and comparing it with the commitment
  for: [what, evidence-1, evidence-2]
- id: claim-checks-secret
  source: "0x63ec48649150b01e015bc65008369ffac845747a"
  file: SwapCreator.sol
  lines: [291, 301]
  has: "verifySecret(_secret, _swap.claimCommitment);"
  says: a claim reveals the claimer's secret and is accepted only if it matches the claim commitment
  for: [what, evidence-1]
- id: verify-reverts
  source: "0x63ec48649150b01e015bc65008369ffac845747a"
  file: SwapCreator.sol
  lines: [330, 332]
  has: "if (!mulVerify(uint256(_secret), uint256(_hashedPubkey))) revert InvalidSecret();"
  says: when the address does not come back, the check reverts
  for: [what, justification]
- id: claim-deadline
  source: "0x63ec48649150b01e015bc65008369ffac845747a"
  file: SwapCreator.sol
  lines: [296, 297]
  has: "if (block.timestamp >= _swap.timeout2) revert TooLateToClaim();"
  says: no claim succeeds after the second deadline
  for: [justification]
- id: refund-checks-secret
  source: "0x63ec48649150b01e015bc65008369ffac845747a"
  file: SwapCreator.sol
  lines: [307, 324]
  has: "verifySecret(_secret, _swap.refundCommitment);"
  says: the owner's refund is checked the same way with the refund commitment
  for: [justification]
- id: real-claim
  tx: "0x41b891e5eed47140f0fa6abb0266cff746512cf8b00b84cfb5292198a6234dff"
  to: "0x63ec48649150b01e015bc65008369ffac845747a"
  ok: true
  says: the contract's one claim, of 2026-11-29, revealed its secret and succeeded
  for: [evidence-1]
- id: secret-is-key
  call: "0x63ec48649150b01e015bc65008369ffac845747a"
  fn: mulVerify(uint256,uint256)(bool)
  args:
  - "0x03228fef16a476ec392367a8469437d9581b1cbb00baf7681253e072179c45e1"
  - "0xcb3a298cac60c112c8cb354ea4e305e1e3e871ff55fff3d1a32dd3b6af412c1e"
  is: true
  says: the contract's own mulVerify says that claim's secret is the key of 0xa4e305e1, the address its commitment names
  for: [what, evidence-1]
- id: key-address-empty
  code: "0xa4e305e1e3e871ff55fff3d1a32dd3b6af412c1e"
  is: empty
  says: that address holds no code, so whoever has the secret can still give it code
  for: [notes, evidence-1]
- id: replay-today
  replay: "0x41b891e5eed47140f0fa6abb0266cff746512cf8b00b84cfb5292198a6234dff"
  run: today
  ok: true
  says: the real claim succeeds when replayed as it was
  for: [notes]
- id: replay-more-gas
  replay: "0x41b891e5eed47140f0fa6abb0266cff746512cf8b00b84cfb5292198a6234dff"
  run: eip8151_more_gas
  ok: true
  says: under EIP-8151 with 300,000 more gas and no code at the secret's address the claim succeeds
  for: [notes]
- id: replay-signer-code
  replay: "0x41b891e5eed47140f0fa6abb0266cff746512cf8b00b84cfb5292198a6234dff"
  run: eip8151_signer_code
  ok: false
  says: under EIP-8151 with code at the address of the revealed secret the claim reverts
  for: [notes]
- id: test-funding
  tx: "0x5fcc2d198ac23ee188c0c944ea5b24f05aca11918c84c2410ed788d9c98d233d"
  to: "0xf271991b92f3db8280cfdf0f3243f19b48063355"
  ok: true
  says: the swap's claimer 0x4fb31995 sent its owner 0xf271991b 0.0101 ETH before the swap
  for: [justification, whose]
- id: test-funding-before
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0xf271991b92f3db8280cfdf0f3243f19b48063355"]
  is: "2232600232056164"
  at: 26519783
  says: the owner held 0.0022 ETH before that payment
  for: [justification, whose]
- id: test-funding-after
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0xf271991b92f3db8280cfdf0f3243f19b48063355"]
  is: "12332600232056164"
  at: 26519784
  says: and 0.0101 ETH more after it
  for: [justification, whose]
- id: no-proxy
  storage: "0x63ec48649150b01e015bc65008369ffac845747a"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for: [upgradeable, justification]
- id: no-upgrade
  selector: "0x63ec48649150b01e015bc65008369ffac845747a"
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for: [upgradeable, justification, action]
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "parithosh:01a25b38-79e8, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all claims settled for this copy: mulVerify checks secrets with ecrecover (16-19, 330-332), its one claim revealed the secret, and the funding checks show the linked test accounts"
  claims: "821c50e61af9fc359fca1a53d52358f997302eee84abf2a238499ad0d6084488"
- who: "parithosh:01a25b38-79e8, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: re-checked after evidence-2 gained its backing: mulverify's ecrecover check (16-19) also settles the source bullet; all other claims unchanged and settled"
  claims: "6c2bf682a810363d36d3eb008ec1b323d59a96ce6a1af678145cf1748c8b2816"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Kept claims rest on running checks (ecrecover use, the real claim, the key's empty address, no upgrade path); sentences only an unrecorded replay proves are now Questions, so a candidate."
  claims: "323de1fa05ca518d0a87e7e42debd9dbe6c9ee6c57a48a1174867653a8af79a3"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block, and the rewritten What happens is backed by the card's existing checks plus the amended EIP-8151 text (ref amended, aa898f9d): ecRecover returns empty for rejected code unless that account's own code vouched in the same transaction, and the base cost is 2,800 gas plus 3,100 cold or 200 warm. The secret is checked as a key through ecrecover against a committed address (the generator and key checks); whoever gives that address code first gains from the failed reveal and will not vouch, and the empty answer comes from code, not gas. The rating is unchanged."
  claims: "878db31d6bf5e100a821dde91b1dcfee6733d9eae99670671672df1bd6375dd5"
- who: "skylenet:T-01a264c0-363f-73ff-ada8-1422e47f7d10, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Settled by the source and ok checks: claim and refund verify each revealed secret through ecrecover (Secp256k1.sol:17), its one claim succeeded, and that secret's address holds no code."
  claims: "6193b7cca735d331c34c0b01a0bb2b3477819c45466adc426de31f609b383e93"
- who: "skylenet:T-01a264c0-363f-73ff-ada8-1422e47f7d10, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Settled by re-run checks and source: claim and refund verify each revealed secret via ecrecover (Secp256k1.sol:17), the claim's secret is the key of empty 0xa4e305e1, refund still pays the owner."
  claims: "720d370f464760758e69ff61924ef99e032880f24e73f214f250f603f57a9dad"
- who: "skylenet:T-01a264c0-363f-73ff-ada8-1422e47f7d10, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Settled by source and node: claim and refund check each revealed secret with ecrecover, the only Claimed event through block 26588000 is the recorded one, and its secret's address holds no code."
  claims: "323de1fa05ca518d0a87e7e42debd9dbe6c9ee6c57a48a1174867653a8af79a3"
related: []
---

## What happens

Swaps pay out when one side reveals a secret key, checked with ecrecover. Whoever sees it first can give its address code: the claim fails for good, and the owner can refund after the deadline. No amendment helps: who gave it code gains, and code, not gas, empties the answer.

## Evidence

- [Its one claim](https://etherscan.io/tx/0x41b891e5eed47140f0fa6abb0266cff746512cf8b00b84cfb5292198a6234dff) revealed a
  key whose address holds no code.
- [The verified source](https://etherscan.io/address/0x63ec48649150b01e015bc65008369ffac845747a#code) checks each secret
  as `ecrecover(0, 27, gx, secret·gx)`, the same code as the SwapCreator of 2023.

## Reviewer notes

### Mechanism

The same runtime code as the SwapCreator at `0x377ed3a6` (same code hash; a triage entry of its own): `claim` and
`claimRelayer` run `verifySecret(_secret, claimCommitment)`, `refund` runs it with the refund commitment, and
`mulVerify` computes `ecrecover(0, 27, gx, secret·gx mod n)`, the address of secret·G. The revealed secret is the
private key of that address; under EIP-7851 whoever sees it before the claim lands (the owner, the mempool, a relayer,
a builder) gives the address `0xef0101||delegate`, and the claim reverts from then on. No claim succeeds after
`timeout2`, when the owner's refund pays the deposit back.

### Checks

- Block 26,588,000: not a proxy, no upgrade function, no owner; held nothing.
- Use: created on 2026-11-29 by `0x384294dc`, which funded the swap's owner `0xf271991b` the same day; one swap of
  0.0103 ETH, claimed by `0x4fb31995`, which had sent the owner 0.0101 ETH. The same two accounts ran a swap on the
  SwapCreator of 2023 that day.
- Found by a scan of every block from 24,700,000 to 26,589,000 for transactions whose input holds the generator's x
  (task #282): created after the study's code snapshot.

### Questions

- Rests on replays of tx 0x41b891e5eed47140f0fa6abb0266cff746512cf8b00b84cfb5292198a6234dff, which the published record lacks: that the claim, replayed, succeeds today; under EIP-8151 as sent runs out of gas (its sender's limit); with 300,000 more gas succeeds, reverts with ordinary code or `0xef0101` at the secret's address, and succeeds with `0xef0100` there.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judged and checked (task #282).
- 2026-12-09: confirmed for #669 by a reader other than the finder (parithosh:01a25b38-79e8, Zhipu (GLM)); the use
- 2026-12-18: rewritten for the amended EIP-8151.
  question is answered by the card's own check: its one swap ran between the deployer's linked test accounts, so only
  their own money was at stake at the block, and the rating stands as of the block.
- 2026-12-13: claims resting on unrecorded replays moved to Questions (#2320)
