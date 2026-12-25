---
id: realitio-v2-1-arbitratorwithappeals-f72cfd1b-stipend-locked-payout
format: 2
title: "Kleros arbitrator for Reality.eth pays rewards by a send others can trigger"
status: confirmed
severity: INFORMATIONAL
justification: "Anyone may trigger the payout and loses nothing if it fails; a coded user's claim is cleared and the ETH stays."
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-25
block: 26709000
contract:
  address: "0xf72cfd1b34a91a64f9a98537fe63fbab7530adca"
  name: "Realitio_v2_1_ArbitratorWithAppeals"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf72cfd1b34a91a64f9a98537fe63fbab7530adca#code
  proxy_of:
  copies: 1
  family:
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
action: "Pay with call, or keep a failed amount claimable, in a new deployment; a coded backer loses its reward today."
evidence_level: source
checks:
- id: withdraw
  source: "0xf72cfd1b34a91a64f9a98537fe63fbab7530adca"
  file: contracts/RealitioArbitratorWithAppealsBase.sol
  lines: [275, 280]
  has: ") public override returns (uint256 amount) {"
  says: "anyone may withdraw for any contributor"
  for: [what, evidence-1, justification]
- id: zero
  source: "0xf72cfd1b34a91a64f9a98537fe63fbab7530adca"
  file: contracts/RealitioArbitratorWithAppealsBase.sol
  line: 289
  has: "round.contributions[_contributor][_ruling] = 0;"
  says: "the user's contribution is cleared before the payment"
  for: [what, evidence-1, justification]
- id: send
  source: "0xf72cfd1b34a91a64f9a98537fe63fbab7530adca"
  file: contracts/RealitioArbitratorWithAppealsBase.sol
  line: 290
  has: "_contributor.send(amount);"
  says: "the payment is a send whose result is not checked"
  for: [what, evidence-1, justification, action]
- id: all
  source: "0xf72cfd1b34a91a64f9a98537fe63fbab7530adca"
  file: contracts/RealitioArbitratorWithAppealsBase.sol
  lines: [255, 259]
  has: ") external override {"
  says: "anyone may withdraw all rounds for any contributor"
  for: [evidence-2]
- id: push-plain
  call: "0x00000000219ab540356cbb839cbe05303d7705fa"
  data: "0x00000000"
  override:
    "0x00000000219ab540356cbb839cbe05303d7705fa":
      code: "0x7387c4c9d0ba2ef7ab82dd7ba7b743e3840ab6868331611fe0527ffe2dddeb7eea8e9e34d09c2964393878714198552f7b41381407e8bfee7312196000527f9e74884400000000000000000000000087c4c9d0ba2ef7ab82dd7ba7b743e3846020527f0ab68683000000000000000000000000000000000000000000000000000000006040527f00000001000000000000000000000000000000000000000000000000000000006060526000600060646000600073f72cfd1b34a91a64f9a98537fe63fbab7530adca5af161200052611fe0517387c4c9d0ba2ef7ab82dd7ba7b743e3840ab686833103612020526040612000f3"
  is: "0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000006bf5452f1cb8000"
  at: 26191751
  says: "before the real payout in block 26,191,752, a third party's call pays the user 0.4862 ETH"
  for: [what, evidence-2, justification, action]
- id: push-coded
  call: "0x00000000219ab540356cbb839cbe05303d7705fa"
  data: "0x00000000"
  override:
    "0x00000000219ab540356cbb839cbe05303d7705fa":
      code: "0x7387c4c9d0ba2ef7ab82dd7ba7b743e3840ab6868331611fe0527ffe2dddeb7eea8e9e34d09c2964393878714198552f7b41381407e8bfee7312196000527f9e74884400000000000000000000000087c4c9d0ba2ef7ab82dd7ba7b743e3846020527f0ab68683000000000000000000000000000000000000000000000000000000006040527f00000001000000000000000000000000000000000000000000000000000000006060526000600060646000600073f72cfd1b34a91a64f9a98537fe63fbab7530adca5af161200052611fe0517387c4c9d0ba2ef7ab82dd7ba7b743e3840ab686833103612020526040612000f3"
    "0x87c4c9d0ba2ef7ab82dd7ba7b743e3840ab68683":
      code: "0x60005460010160005560006000f3"
  is: "0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000"
  at: 26191751
  says: "the same with code at that account that needs more than 2,300 gas: the call succeeds and nothing arrives"
  for: [what, evidence-2, justification, action]
- id: arbitrator
  call: "0xf72cfd1b34a91a64f9a98537fe63fbab7530adca"
  fn: "arbitrator()(address)"
  is: "0x988b3a538b618c7a603e1c11ab82cd16dbe28069"
  says: "disputes go to Kleros's live court contract"
  for: [notes]
- id: balance
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xf72cfd1b34a91a64f9a98537fe63fbab7530adca"]
  is: 0
  says: "the contract holds 0 ETH"
  for: [whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aefd-24bb-742e-b229-c0e28fca3e4d, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: push checks at block 26,191,751: 0.4862 ETH plain, nothing coded; contributions cleared (289) before an unchecked send (290); no owner functions"
  claims: "f5d7027b8d60896b59b851aed264927e676e3a94208071099c28c936ccc5df44"
related: []
---

## What happens

People pay appeal fees here to back an answer to a Reality.eth question in Kleros's court, and get rewards or refunds back by send, in a call someone else can make. The claim is cleared first, so if the backer's account has code that can't take the 2,300-gas stipend, the ETH stays here unclaimed.

## Evidence

- [withdrawFeesAndRewards](https://etherscan.io/address/0xf72cfd1b34a91a64f9a98537fe63fbab7530adca#code) is public for any contributor: it clears the contribution, then sends the amount without checking the result.
- [withdrawFeesAndRewardsForAllRounds](https://etherscan.io/address/0xf72cfd1b34a91a64f9a98537fe63fbab7530adca#code) is open to anyone; run just before a real refund of 0.486 ETH in block 26,191,752, it pays nothing to a coded account.

## Reviewer notes

### Mechanism

withdrawFeesAndRewards (lines 275-294) needs only a resolved question. It computes the contributor's amount, clears round.contributions (289) and pays with _contributor.send(amount) (290), ignoring the result; withdrawFeesAndRewardsForAllRounds (255-267) loops over it. A send to an account whose code needs more than 2,300 gas fails, the caller's transaction succeeds, and nothing records the claim again. A user can call it first, but so can another caller. The contract has no owner and no function sends ETH elsewhere. It holds no ETH at the block.

### Checks

- eth_getCode at block 26,709,000: 9,674 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,709,000: no answer
- Sourcify for 0xf72cfd1b34a91a64f9a98537fe63fbab7530adca: verified, name Realitio_v2_1_ArbitratorWithAppeals
- value at block 26,709,000: 0.00 ETH + 0 priced tokens = $0
- Executed as read-only calls at block 26,191,751, before a real refund, from a stand-in for the sender: 0.4862 ETH arrives while the user has no code, and nothing once it has code that writes storage.
- The past refund read was sent by the payee itself.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26709000.
- 2026-12-25: #5413: filed as a candidate under PQ-40, with the Kleros list contracts.
- 2026-12-25: confirmed (#5440): the refund before block 26,191,752 re-run with storage-writing code at the user: 0.4862 ETH arrives without code, nothing with it while the call succeeds. No owner, and no other function sends ETH. INFORMATIONAL under R3: only the backer who takes code loses.
