---
id: contract-7df19ad2-revealed-secret-blocked
format: 2
title: Whoever sees a revealed swap secret can block this contract's claim
status: candidate
severity: CRITICAL
justification: A blocked claim leaves the deposit to the owner's refund and the claimer loses; the contract cannot be changed.
category: voided-by-migration
pattern: PQ-35
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x7df19ad2321ad2da0f20e9c1d51378d9eb100ea6"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x7df19ad2321ad2da0f20e9c1d51378d9eb100ea6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Stop new swaps here before EIP-8151 activates, and check claim and refund secrets without ecrecover in a new contract.
evidence_level: bytecode
checks:
- id: generator
  bytecode: "0x7df19ad2321ad2da0f20e9c1d51378d9eb100ea6"
  has: "7f79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798"
  says: the code pushes the secp256k1 generator's x, the constant of the multiply-by-G use of ecrecover
  for: [what]
- id: real-claim
  tx: "0x9bf4ab7c42d49cf7453d0b9a5e23097b0a6d95452eeb5061e008217b3edf9726"
  to: "0x7df19ad2321ad2da0f20e9c1d51378d9eb100ea6"
  ok: true
  says: a real claim of 2026-12-05 revealed its secret and succeeded
  for: [evidence-1]
- id: secret-is-key
  call: "0x7df19ad2321ad2da0f20e9c1d51378d9eb100ea6"
  fn: mulVerify(uint256,uint256)(bool)
  args:
  - "0x023d7b2a958b457e0202ef8e8e725a22529839f837e6e19b1bf69cad3ba26f75"
  - "0xa89af6d53582961fb3ebe81f49116df88157961c28fb786d51610bfed2f99e13"
  is: true
  says: the contract's own mulVerify says that claim's secret is the key of 0x49116df8, the address its claim commitment names
  for: [what, evidence-1]
- id: key-address-empty
  code: "0x49116df88157961c28fb786d51610bfed2f99e13"
  is: empty
  says: that address holds no code, so whoever has the secret can still give it code
  for: [notes, evidence-1]
- id: claim-paid-before
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0x7df19ad2321ad2da0f20e9c1d51378d9eb100ea6"]
  is: "204991500000000000"
  at: 26561730
  says: the contract held that swap's 0.2049915 ETH before the claim
  for: [evidence-2]
- id: claim-paid-after
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0x7df19ad2321ad2da0f20e9c1d51378d9eb100ea6"]
  is: "0"
  at: 26561731
  says: the claim paid it all out
  for: [evidence-2]
- id: claimer-before
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0x7fc0faeaecfe19e409f952e065ce9f45a177ba7b"]
  is: "141278835150000"
  at: 26561730
  says: the claimer 0x7fc0faea held almost nothing before the claim
  for: [evidence-2]
- id: claimer-after
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0x7fc0faeaecfe19e409f952e065ce9f45a177ba7b"]
  is: "205083074557979661"
  at: 26561731
  says: after the claim it held the swap's 0.2049915 ETH more, less its gas
  for: [evidence-2]
- id: maker-claims
  tx: "0x7640e7fda80ecd929f60329ef62fdb23fe8015e00f90b249d3fcbec5f8748b9e"
  to: "0x7df19ad2321ad2da0f20e9c1d51378d9eb100ea6"
  ok: true
  says: a claim of 2026-12-07 by 0xce65a32e, the depositor of the swap claimed on 2026-12-05, of another account's deposit
  for: [evidence-2, whose]
- id: replay-today
  replay: "0x9bf4ab7c42d49cf7453d0b9a5e23097b0a6d95452eeb5061e008217b3edf9726"
  run: today
  ok: true
  says: the real claim succeeds when replayed as it was
  for: [notes]
- id: replay-eip8151
  replay: "0x9bf4ab7c42d49cf7453d0b9a5e23097b0a6d95452eeb5061e008217b3edf9726"
  run: eip8151
  ok: true
  says: under EIP-8151 with no code at the secret's address the claim still succeeds
  for: [notes]
- id: replay-signer-code
  replay: "0x9bf4ab7c42d49cf7453d0b9a5e23097b0a6d95452eeb5061e008217b3edf9726"
  run: eip8151_signer_code
  ok: false
  says: under EIP-8151 with code at the address of the revealed secret the claim reverts
  for: [notes]
- id: replay-signer-delegated
  replay: "0x9bf4ab7c42d49cf7453d0b9a5e23097b0a6d95452eeb5061e008217b3edf9726"
  run: eip8151_signer_delegated
  ok: true
  says: with a 7702 delegation there instead, the claim succeeds
  for: [notes]
- id: maker-replay-signer-code
  replay: "0x7640e7fda80ecd929f60329ef62fdb23fe8015e00f90b249d3fcbec5f8748b9e"
  run: eip8151_signer_code
  ok: false
  says: the claim of 2026-12-07 reverts the same way with code at its secret's address
  for: [notes]
- id: no-proxy
  storage: "0x7df19ad2321ad2da0f20e9c1d51378d9eb100ea6"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for: [upgradeable, justification]
- id: no-upgrade
  selector: "0x7df19ad2321ad2da0f20e9c1d51378d9eb100ea6"
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for: [upgradeable, justification]
- id: no-owner
  call: "0x7df19ad2321ad2da0f20e9c1d51378d9eb100ea6"
  fn: owner()(address)
  reverts: true
  says: the contract answers no owner
  for: [justification, action]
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
  rating: CRITICAL
reviews:
- who: "parithosh:01a25b38-79e8, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all claims settled: the bytecode holds the generator, the real claim's secret resolved to its commitment's address and the balances show the payout, and no owner, proxy or upgrade exists"
  claims: "3d707126af66a1c1e87d77f170692fedf66fcfb5f87a7fb5a2f8a117580a62f1"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Kept claims rest on running checks (ecrecover use, the real claim, the key's empty address, no upgrade path); sentences only an unrecorded replay proves are now Questions, so a candidate."
  claims: "4860d0f154185251790c458a5de4691ab65c8eeb48aec104f6c83c077e204021"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block, and the rewritten What happens is backed by the card's existing checks plus the amended EIP-8151 text (ref amended, aa898f9d): ecRecover returns empty for rejected code unless that account's own code vouched in the same transaction, and the base cost is 2,800 gas plus 3,100 cold or 200 warm. The secret is checked as a key through ecrecover against a committed address (the generator and key checks); whoever gives that address code first gains from the failed reveal and will not vouch, and the empty answer comes from code, not gas. The rating is unchanged."
  claims: "539e612b589065a5da2dc2ec9d2910f8aeff66e5619940995fe907329acc03e8"
- who: "skylenet:T-01a264c0-363f-73ff-ada8-1422e47f7d10, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims rest on re-run checks: mulVerify/ecrecover in the claim path, the real claim and its payout, the empty key address, no owner, proxy or upgrade; node reads settle depositor and refund gates."
  claims: "a922fb095260ef35517ced6f5772b543f9680dc6ac7d0526df19940e556a0de6"
- who: "skylenet:T-01a264c0-363f-73ff-ada8-1422e47f7d10, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim rests on re-run checks: the claim's ecrecover secret scheme and payout (generator, mulVerify, traces), the 2026-12-05 claim paid a non-depositor, no owner, proxy or upgrade; the skipped replays back no shown claim"
  claims: "b66a222892753d55f2c126f0a5752ff596c1f6f992d74f0f0af53bbc331113eb"
- who: "skylenet:T-01a264c0-363f-73ff-ada8-1422e47f7d10, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run checks settle it: the claim's secret is the key of its commitment's empty-code address, the trace pays the claimer, and no owner, proxy or upgrade exists; the unrecorded replays stay Questions."
  claims: "d78b212309ab6d990802ac7315bcc3111bc6dda5e711f3801cae0381a25a30af"
- who: "skylenet:T-01a264c0-363f-73ff-ada8-1422e47f7d10, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims settled: the claim's calldata names owner 0xce65a32e, so it paid a claimer other than its depositor; the secret is the key of the empty-code commitment address; no owner, proxy or upgrade."
  claims: "4860d0f154185251790c458a5de4691ab65c8eeb48aec104f6c83c077e204021"
related: []
---

## What happens

Swaps here pay the claimer when it reveals a secret key, checked with ecrecover. Whoever sees that secret first can give its address code, and the claim then fails. No amendment helps: whoever gave the address code gains from the failure, and the answer is empty from code, not gas.

## Evidence

- [A real claim](https://etherscan.io/tx/0x9bf4ab7c42d49cf7453d0b9a5e23097b0a6d95452eeb5061e008217b3edf9726) revealed a
  key whose address holds no code.
- That claim paid the swap's 0.205 ETH to [an account](https://etherscan.io/address/0x7fc0faeaecfe19e409f952e065ce9f45a177ba7b)
  other than its depositor, who claims other accounts' swaps too.

## Reviewer notes

### Mechanism

The code is unverified; its calls show an ETH atomic swap in the SwapCreator style with three deadlines. `0x5eeb01fc`
locks ETH in a new swap (owner, claimer, claim and refund commitments, three timestamps, asset, value, nonce),
`0x02f6d07a` sets it ready, and the claim `0xef3dbd15` takes the swap and a 32-byte secret, requires the caller to be
the claimer, calls `0x01` with hash 0, v 27, `r` the generator's x and `s` the secret times x, compares the answer
with the commitment's low 160 bits and pays the claimer; `mulVerify` (`0xb32d1b4f`) exposes the same check. The
secret is the private key of the commitment's address.

### Checks

- Calls simulated on the node (`eth_call` on the state before the claim of 2026-12-05, block 26,561,730, with a
  time override): the claim passes for the claimer before the second deadline, reverts `OnlySwapClaimer()` for others
  and `TooLateToClaim()` between the second and third deadlines, and passes again after the third; `0x6e5e7ad8`, the
  owner's refund, reverts `NotTimeToRefund()` outside that window and reaches only `InvalidSecret()` inside it. So a
  blocked claim leaves the deposit to the owner's refund.
- Use (node logs, Blockscout): 7 swaps by the block, from 2026-11-26 to 2026-12-07, of 0.0011 to 0.235 ETH, among
  9 accounts, and an eighth on 2026-12-09; `0xce65a32e` claimed three of all eight and deposited one. Not
  upgradeable: no proxy slot, upgrade function or owner.
- Found by a scan of every block from 24,700,000 to 26,589,000 for transactions whose input holds the generator's x
  (task #282): it was created at 26,484,856, after the study's code snapshot.

### Questions

- Rests on replays of tx 0x9bf4ab7c42d49cf7453d0b9a5e23097b0a6d95452eeb5061e008217b3edf9726, which the published record lacks: whoever sees the secret first can give its address code (EIP-8151 with EIP-7851), so the claim fails for good and the owner can take the deposit back by refund; the real claim, replayed, succeeds today and under EIP-8151, reverts with code or `0xef0101` at the secret's address, succeeds with `0xef0100`.
- Rests on a replay of tx 0x7640e7fda80ecd929f60329ef62fdb23fe8015e00f90b249d3fcbec5f8748b9e which the published record lacks: the claim of 2026-12-07 reverts the same way.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judged and checked (task #282).
- 2026-12-09: confirmed for #669 by a reader other than the finder (parithosh:01a25b38-79e8, Zhipu (GLM)). Who runs
- 2026-12-18: rewritten for the amended EIP-8151.
  it and what a claimer delivers on the other chain are off this contract and change neither the finding nor the
  rating, which rests on what the checks show (no update path; claimers other than the swap's depositor lose a
  blocked claim); the mempool question settled: it decides how easily a secret is seen early, not whether the check
  can be blocked.
- 2026-12-13: claims resting on unrecorded replays moved to Questions (#2320)
