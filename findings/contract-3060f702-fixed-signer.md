---
id: contract-3060f702-fixed-signer
format: 2
title: RFQ fills stop if the quote key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, takers lose the fill and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3060f702416e9bb5aa9bda1af85bf839969ae490'
  code: bytecode
  code_url: https://etherscan.io/address/0x3060f702416e9bb5aa9bda1af85bf839969ae490#code
  proxy_of: '0x0d14c73344366055185734e237f44740354037c5'
  copies: 1
  upgradeable: 'yes'
  admin: '0x10af605961c7f452fec138c793f758d3c7373200'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Before the quote key's account takes real code, upgrade the proxy to code with a new quote signer.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0x3060f702416e9bb5aa9bda1af85bf839969ae490'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0d14c73344366055185734e237f44740354037c5'
  says: the proxy runs the implementation 0x0d14c733… at the block
  for:
  - notes
- id: admin-slot
  storage: '0x3060f702416e9bb5aa9bda1af85bf839969ae490'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x10af605961c7f452fec138c793f758d3c7373200'
  says: the proxy's admin is the ProxyAdmin 0x10af6059…
  for:
  - action
- id: admin-owner
  call: '0x10af605961c7f452fec138c793f758d3c7373200'
  fn: owner()(address)
  is: '0x651ed4cc2557d2956f1e98e2dbe57c755403ce26'
  says: the ProxyAdmin is owned by the quote key's address
  for:
  - action
  - justification
  - what
- id: upgrade-fn
  selector: '0x10af605961c7f452fec138c793f758d3c7373200'
  fn: upgradeAndCall(address,address,bytes)
  says: the ProxyAdmin has upgradeAndCall, which replaces the proxy's code
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x3060f702416e9bb5aa9bda1af85bf839969ae490'
  fn: owner()(address)
  is: '0x651ed4cc2557d2956f1e98e2dbe57c755403ce26'
  says: the contract's owner is the quote key's address
  for:
  - evidence-3
- id: signer-eoa
  code: '0x651ed4cc2557d2956f1e98e2dbe57c755403ce26'
  is: empty
  says: the quote key's account has no code at the block
  for:
  - what
- id: signer-const
  bytecode: '0x0d14c73344366055185734e237f44740354037c5'
  has: 73651ed4cc2557d2956f1e98e2dbe57c755403ce26
  says: the implementation pushes the key 0x651ed4cc… as a constant
  for:
  - evidence-1
  - what
- id: signer-near
  bytecode: '0x0d14c73344366055185734e237f44740354037c5'
  has: 610f26610f2f9173651ed4cc2557d2956f1e98e2dbe57c755403ce26
  says: the constant key is pushed with the continuation 0x0f2f that runs after the recovery
  for:
  - evidence-1
  - what
- id: recover-compare
  bytecode: '0x0d14c73344366055185734e237f44740354037c5'
  has: 5b6001600160a01b03160361117e57
  says: at 0x0f2f the recovered address is compared with the key and a mismatch jumps to the bad-sig revert at 0x117e
  for:
  - evidence-1
  - justification
  - what
- id: bad-sig
  bytecode: '0x0d14c73344366055185734e237f44740354037c5'
  has: '6662616420736967'
  says: the code holds the revert reason "bad sig"
  for:
  - evidence-1
  - justification
  - what
- id: taker
  bytecode: '0x0d14c73344366055185734e237f44740354037c5'
  has: 6c31b0b63632b9109eba30b5b2b9
  says: 'the code holds the revert reason "caller!=taker": the fill is sent by the quote''s taker'
  for:
  - what
- id: no-1271
  bytecode: '0x0d14c73344366055185734e237f44740354037c5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0d14c73344366055185734e237f44740354037c5'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: withdraw-owner
  call: '0x3060f702416e9bb5aa9bda1af85bf839969ae490'
  at: 24209940
  from: '0x651ed4cc2557d2956f1e98e2dbe57c755403ce26'
  data: '0xe5849cf4aaaebeba3810b1e6b70781f14b2d72c1cb89c0b2b320c43bb67ff79f562f5ff4000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: while the proxy held WETH, the owner's direct withdrawInventory to any address succeeded
  for:
  - evidence-3
- id: withdraw-stranger
  call: '0x3060f702416e9bb5aa9bda1af85bf839969ae490'
  from: '0x000000000000000000000000000000000000dead'
  data: '0xe5849cf4aaaebeba3810b1e6b70781f14b2d72c1cb89c0b2b320c43bb67ff79f562f5ff4000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x118cdaa7'
  says: withdrawInventory reverts for anyone but the owner
  for:
  - evidence-3
- id: deposit-stranger
  call: '0x3060f702416e9bb5aa9bda1af85bf839969ae490'
  from: '0x000000000000000000000000000000000000dead'
  data: '0xe54c80b1aaaebeba3810b1e6b70781f14b2d72c1cb89c0b2b320c43bb67ff79f562f5ff40000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x118cdaa7'
  says: only the owner can deposit inventory
  for:
  - whose
- id: deposit-tx
  tx: '0x66306102c7c928d5fbb4dc928abba4a2078b201928a722c6b65a5e24b9ffff23'
  to: '0x3060f702416e9bb5aa9bda1af85bf839969ae490'
  ok: true
  says: the inventory was deposited through the owner-only deposit function
  for:
  - whose
- id: fill-tx
  tx: '0x753aa94d12a9ec14a88456817c53c0212f6a2451000d72c0f333f9089c8072c0'
  to: '0x3060f702416e9bb5aa9bda1af85bf839969ae490'
  ok: true
  says: a quote fill (selector 0x56a52e7c) by 0x651ed4cc… succeeded and released WETH
  for:
  - evidence-2
  - justification
  - notes
  - what
- id: weth-zero
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3060f702416e9bb5aa9bda1af85bf839969ae490'
  is: 0
  says: the proxy holds no WETH at the block
  for:
  - what
- id: fill-log
  logs: '0x3060f702416e9bb5aa9bda1af85bf839969ae490'
  topic: '0xed8b8c89b00fd2bc45a5c5fbb73f07aea1527f35afdb68aeb2fd033b0b640737'
  topics:
  - '0xaaaebeba3810b1e6b70781f14b2d72c1cb89c0b2b320c43bb67ff79f562f5ff4'
  - '0x000000000000000000000000651ed4cc2557d2956f1e98e2dbe57c755403ce26'
  from: 24209929
  to: 24209929
  count: 1
  says: the fill event in that block names 0x651ed4cc… as the taker who received the WETH
  for:
  - evidence-2
  - what
- id: taker-only
  call: '0x3060f702416e9bb5aa9bda1af85bf839969ae490'
  from: '0x000000000000000000000000000000000000dead'
  data: '0x56a52e7c00000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000001be3c484b102e44271923928b184d93caf9a9762f37f17daff776ff538d9fe2ba0585668843a5bcc8b1621825adb7f547884c0d15ac2d8b4149cddfd1535ae7b6d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000651ed4cc2557d2956f1e98e2dbe57c755403ce26000000000000000000000000651ed4cc2557d2956f1e98e2dbe57c755403ce260000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000048178029d7000000000000000000000000000000000000000000000000000000012a05f2000000000000000000000000000000000000000000000000000000000069634f43ee3eeb2110bb515eaf985041646389639bd9a55edfe0959d5ed97f8a1135c32100000000000000000000000000000000000000000000000000000000000000034554480000000000000000000000000000000000000000000000000000000000'
  reverts_with: caller!=taker
  says: a real quote fill sent by anyone but the taker it names reverts with caller!=taker
  for:
  - justification
  - what
- id: withdraw-owner-only
  call: '0x3060f702416e9bb5aa9bda1af85bf839969ae490'
  from: '0x000000000000000000000000000000000000dead'
  data: '0xe5849cf4aaaebeba3810b1e6b70781f14b2d72c1cb89c0b2b320c43bb67ff79f562f5ff4000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x118cdaa7'
  says: withdrawInventory reverts for anyone but the owner
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-3060f702, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: PQ-17, not PQ-19: fills are called only by the quote''s taker, and withdrawInventory
    only by the owner, so the signed path takers use has no direct twin for them; justification: should say takers
    can no longer fill until an upgrade replaces the fixed quote key, not that the key can pay out inventory directly
    (the card was edited after this answer)'
- who: reader-25, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Proxy (ProxyAdmin owned by the quote key 0x651ed4cc) running the unverified RFQ desk 0x0d14c733:
    a taker is paid from inventory only on a quote signed by the key fixed in the implementation. PQ-17 notice,
    INFORMATIONAL from MEDIUM: breaks only if that key moves to real code, and an upgrade can replace it. Reader
    correction from the refuter''s objection: the author had PQ-19 on the owner''s withdrawInventory, but a fill
    needs the named taker and withdrawInventory is owner-only, so the owner''s call does not do the takers'' act;
    the card is now PQ-17 with those checks, and its justification and action point to the upgrade. Holds no WETH.
    Candidate at bytecode level.'
- who: "reader-25"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the proxy runs 0x0d14c733 whose fill compares with constant 0x651ed4cc; fills need the named taker; ProxyAdmin owned by the key can upgrade"
  claims: "3a6519cf8614fe9b73d3c5d3dc610cffd7338be197f8b77d8a6e1e007310dd28"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: takers hold the key's signature and lose the fill; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "a905f0d26fca544aa369d5dfbde07f7ca7c03e2aa7ef86d2860fa2baa5aaf738"
related: []
---

## What happens

This RFQ desk pays a taker from inventory on a quote signed by one key fixed in its code. If that key's account takes real code, fills stop. Takers cannot make it vouch. Only the named taker fills and only the owner withdraws; an upgrade alone replaces the key. It holds no WETH.

## Evidence

- [The code](https://etherscan.io/address/0x0d14c73344366055185734e237f44740354037c5#code) compares the recovered address with a key fixed in it and reverts with "bad sig"; it has no ERC-1271 path.
- [A fill](https://etherscan.io/tx/0x753aa94d12a9ec14a88456817c53c0212f6a2451000d72c0f333f9089c8072c0) sent by the key's own address released WETH from the inventory.
- [The contract](https://etherscan.io/address/0x3060f702416e9bb5aa9bda1af85bf839969ae490) names the same address as owner, which alone can withdraw inventory.

## Reviewer notes

### Mechanism

The address is a transparent proxy (EIP-1967 slot: 0x0d14c733…, admin: ProxyAdmin 0x10af6059…, owned by 0x651ed4cc…). The implementation is unverified; read from its bytecode. The fill function (selector 0x56a52e7c) requires the caller to be the quote's taker ("caller!=taker"), the quote's maker to equal the constant 0x651ed4cc… ("maker!=signer"), an unexpired quote not used before, then builds an EIP-712 digest (domain name "Sandwich RFQ"), recovers the signer with OpenZeppelin ECDSA (staticcall to precompile 1 with all gas) and compares it with the same constant (pushed with continuation 0x0f2f; the compare at 0x0f2f jumps to the "bad sig" revert at 0x117e). On success it marks the quote used, checks slippage, the inventory record and the token balance, lowers the inventory and transfers the token to the taker. withdrawInventory (owner-only) lowers the same inventory and transfers the token to any address; the owner at the block is 0x651ed4cc…, the quote key itself. The ProxyAdmin owner, the same address, can upgrade to code with another signer. At the block the proxy holds no WETH, so a fill would fail on its balance check until the owner deposits again (owner-only deposit, selector 0xe54c80b1). Amended text: takers send the key's signature and lose the fill when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the recovery is a staticcall to precompile 1 that forwards all gas (bytes 60015afa).
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code.
- Ruled out: an unused address: this proxy was configured, funded and filled a quote in blocks 24,209,852 to 24,209,953; the implementation's own row is a separate entry.
- Ruled out: a closed path: the owner key is an account with no code at the block and can deposit inventory again, so fills can restart.
- Ruled out: a signature rechecked later (PQ-15): the quote is checked in the same call that uses it.
- Ruled out: a live fault: the fill pays out only on a quote the fixed key signed; withdraw, sweep and deposit revert for a non-owner.
- Ruled out: PQ-19: withdrawInventory is the owner's alone and a fill needs the named taker (caller!=taker), so the owner's direct call does not do the takers' act.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
