---
id: thresholdverifier-1f5bd767-rotate-signer-before-migrating
format: 2
title: Bridge payouts stop once either of two signers' accounts takes real code
status: confirmed
severity: CRITICAL
justification: "Both signers must sign every payout and any change of signers, so one with real code locks the bridge's funds."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-27
block: 26720000
contract:
  address: "0x1f5bd7674b7486a6db574127ddfda18ff055d737"
  name: "ThresholdVerifier"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1f5bd7674b7486a6db574127ddfda18ff055d737#code
  proxy_of:
  copies: 4
  family: '0xc181c369623b56382b6374f552e185fa4c6232ea3a6a71ac37ad4f1c922592b0'
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: "Rotate to new keys, or to a set with a spare signer, before either signer's account takes real code."
evidence_level: source
checks:
- id: signers
  call: "0x1f5bd7674b7486a6db574127ddfda18ff055d737"
  fn: get_signers()(address[])
  is: ["0x024fbb647d3d7e593c5b4d72bc3da1a219d98902", "0x3baecfb55c0d65da48e53f2c78cd7f2921d9a5bb"]
  says: "the verifier has two signers"
  for: [what, evidence-1, justification, notes]
- id: threshold
  call: "0x1f5bd7674b7486a6db574127ddfda18ff055d737"
  fn: threshold()(uint256)
  is: 2
  says: "both must sign"
  for: [what, evidence-1, justification, action, notes]
- id: recover
  source: "0x1f5bd7674b7486a6db574127ddfda18ff055d737"
  file: contracts/ThresholdVerifier.vy
  line: 134
  has: "a: address = ecrecover(digest, v, r, s)"
  says: "each signature is recovered with ecrecover and nothing else"
  for: [what, evidence-1, notes]
- id: refuse
  source: "0x1f5bd7674b7486a6db574127ddfda18ff055d737"
  file: contracts/ThresholdVerifier.vy
  lines: [135, 136]
  has: "if a == empty(address) or not self.is_signer[a]:"
  says: "an empty recovery is refused, as is any address that is not a signer"
  for: [what, justification, notes]
- id: rotate
  source: "0x1f5bd7674b7486a6db574127ddfda18ff055d737"
  file: contracts/ThresholdVerifier.vy
  lines: [198, 212]
  has: "assert self._verify(self._digest(TAG_ROTATE_PROPOSE, ph), sigs), \"bad threshold sig\""
  says: "a new set of signers needs the present set's signatures"
  for: [what, evidence-2, justification, action, notes]
- id: payout
  source: "0x07a355e00eab935ef06ecb229fe5bd7374c9da5d"
  file: contracts/V1Executor.vy
  line: 93
  has: "assert extcall VERIFIER.verify_action(TAG_EXEC, ph, sigs), \"bad exec sig\""
  says: "the payout contract pays only on this verifier's answer"
  for: [what, evidence-3, notes]
- id: payout-ver
  call: "0x07a355e00eab935ef06ecb229fe5bd7374c9da5d"
  fn: VERIFIER()(address)
  is: "0x1f5bd7674b7486a6db574127ddfda18ff055d737"
  says: "the payout contract trusts this verifier"
  for: [what, evidence-3, notes]
- id: settle
  source: "0x2cc027eb8e0bdc04f17cfbd46079f3861cc64426"
  file: contracts/V1Source.vy
  line: 269
  has: "assert extcall VERIFIER.verify_action(TAG_SETTLE, ph, sigs), \"bad settle sig\""
  says: "the escrow pays the solver only on this verifier's answer"
  for: [evidence-3, notes]
- id: settle-ver
  call: "0x2cc027eb8e0bdc04f17cfbd46079f3861cc64426"
  fn: VERIFIER()(address)
  is: "0x1f5bd7674b7486a6db574127ddfda18ff055d737"
  says: "the escrow trusts this verifier"
  for: [evidence-3, notes]
- id: expired
  source: "0x2cc027eb8e0bdc04f17cfbd46079f3861cc64426"
  file: contracts/V1Source.vy
  lines: [301, 309]
  has: "self._push_exact(d.token, d.sender, d.amount)"
  says: "the sender of a deposit gets it back after its deadline, with no signature"
  for: [notes]
- id: code-1
  code: "0x024fbb647d3d7e593c5b4d72bc3da1a219d98902"
  is: empty
  says: "the first signer is a plain account today"
  for: [notes]
- id: code-2
  code: "0x3baecfb55c0d65da48e53f2c78cd7f2921d9a5bb"
  is: empty
  says: "so is the second"
  for: [notes]
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecrecover returns nothing for an account with real code unless that account's own code vouched earlier in the transaction"
  for: [what, justification]
- id: eth-verifier
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x1f5bd7674b7486a6db574127ddfda18ff055d737"]
  is: 0
  says: "the verifier holds no ETH"
  for: [notes]
- id: eth-payout
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x07a355e00eab935ef06ecb229fe5bd7374c9da5d"]
  is: 0
  says: "the payout contract holds no ETH"
  for: [notes]
- id: eth-escrow
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x2cc027eb8e0bdc04f17cfbd46079f3861cc64426"]
  is: 0
  says: "the escrow holds no ETH"
  for: [notes]
- id: no-owner
  selector: "0x1f5bd7674b7486a6db574127ddfda18ff055d737"
  fn: "owner()"
  absent: true
  says: "the contract has no owner"
  for: [notes, evidence-2]
- id: not-a-proxy
  storage: "0x1f5bd7674b7486a6db574127ddfda18ff055d737"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "no implementation is stored: it is not an EIP-1967 proxy"
  for: [notes, evidence-2]
- id: no-upgrade-to
  selector: "0x1f5bd7674b7486a6db574127ddfda18ff055d737"
  fn: "upgradeTo(address)"
  absent: true
  says: "it has no upgradeTo function"
  for: [notes, evidence-2]
- id: no-upgrade-call
  selector: "0x1f5bd7674b7486a6db574127ddfda18ff055d737"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "nor an upgradeToAndCall function"
  for: [notes, evidence-2]
- id: no-delegatecall
  bytecode: "0x1f5bd7674b7486a6db574127ddfda18ff055d737"
  has: "5af4"
  absent: true
  says: "its code never hands a call over to other code (no GAS, DELEGATECALL in it)"
  for: [notes, evidence-2]
- id: received
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/486a462b260f009037f976607707675d94d752ba/holdings/README.md"
  says: "every token that the verifier, the payout contract and the escrow ever received up to the block: none"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
reviews:
- who: "siriusthemaster:reader, Grok"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signers, threshold, recover and refuse settle the 2 of 2 ecrecover check; rotate shows a new set needs both; payout-ver and settle-ver show both contracts trust this verifier."
  claims: "b85a940a040fd897472f47a19a8a8cd2b1025976561cdb63148e05aac65c6872"
related: []
---

## What happens

This contract checks signatures for the Octo bridge: its payouts need both signers. Each signature is checked with ecrecover only. Once either signer's account takes real code, payouts stop, and so does replacing a signer, which needs both signatures too.

## Evidence

- The [source](https://etherscan.io/address/0x1f5bd7674b7486a6db574127ddfda18ff055d737#code) recovers each signature with ecrecover and refuses anyone but its [two signers](https://etherscan.io/address/0x1f5bd7674b7486a6db574127ddfda18ff055d737#readContract); both must sign.
- [propose_rotation](https://etherscan.io/address/0x1f5bd7674b7486a6db574127ddfda18ff055d737#code) takes new signers only with the present signers' signatures; there is no owner and no upgrade.
- The [payout contract](https://etherscan.io/address/0x07a355e00eab935ef06ecb229fe5bd7374c9da5d#code) and the [escrow](https://etherscan.io/address/0x2cc027eb8e0bdc04f17cfbd46079f3861cc64426#code) name this verifier in their code.

## Reviewer notes

### Mechanism

_verify (line 113) loops over the signatures, calls ecrecover on each, and returns False when one recovers to the zero address or to an address that is not a signer. With a threshold of 2 and two signers, it needs both. propose_rotation and cancel_rotation call the same check, and execute_rotation installs a set already proposed. V1Executor.execute pays a recipient out of the bridge's own tokens, and nothing else moves them, so whatever it holds locks when the verifier refuses. V1Source.settle pays the solver who filled an order; without it the order's sender takes the deposit back after the deadline (refund_expired), so the solver loses what it paid out. Anyone may submit the signatures. Under the amended EIP-8151 a signer with real code recovers to nothing unless its code vouched in the same transaction, which the submitter can't bring about: third-party.

### Checks

- eth_getCode at block 26,720,000: 5,916 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,720,000: no answer
- Sourcify for 0x1f5bd7674b7486a6db574127ddfda18ff055d737: verified, name ThresholdVerifier
- value at block 26,720,000: 0.00 ETH + 0 priced tokens = $0
- The verifier, the payout contract and the escrow hold no ETH at the block and had never received a token (check `received`), so nothing is locked yet; an address that holds nothing is filed like any other.
- OctoRoutingAdapter 0xa1797efe61bd63c6b3f6e3f22e53ee3c7180e449 names this verifier too.
- Three more verifiers run this code with no contract found that trusts them: 0x3d33b938e884f910e663babe668c33716f9b8323, 0xc62c691830ec42111bda68d777823b0f79255bab and 0xf754fe0644c7d3baee20c816455a6afb380ef9c3.
- Ruled out: the users whose deposits wait in the escrow lose nothing: refund_expired needs no signature.

### History

- 2026-12-27: scaffolded by tools/new_finding.py at block 26720000.
- 2026-12-27: filed for #5740 from skylenet's lead on that task.
- 2026-12-28: their ETH is now read; a line on use that no check showed is dropped (#6034).
- 2026-12-29: checks added that it has no owner, no proxy and no upgrade (batch 28, #6034).
- 2026-12-29: the three contracts are shown to hold no token at the block (#6034).
