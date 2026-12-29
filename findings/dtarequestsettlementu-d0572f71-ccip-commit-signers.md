---
id: dtarequestsettlementu-d0572f71-ccip-commit-signers
format: 2
title: "Fund share minter would trust forgeable CCIP messages if its owner opens a lane"
status: confirmed
severity: LOW
justification: "No other chain is allowed, so a forged message mints nothing; requests on Ethereum settle without signatures."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26734000
contract:
  address: "0xd0572f71fd904c242d8998ebf6b3215964cd9632"
  name: "DTARequestSettlementU"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd0572f71fd904c242d8998ebf6b3215964cd9632#code
  proxy_of: "0xe44bcd68f45c58f1be09261dc780ef196155d1bd"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x0eb3babe325bef68379b125a5fbbbdbbfaae757b"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Allow no request contract on another chain until CCIP checks its messages with a post-quantum scheme."
evidence_level: source
checks:
- id: receive
  source: "0xe44bcd68f45c58f1be09261dc780ef196155d1bd"
  file: packages/ccip-receiver/CCIPReceiver.sol
  line: 34
  has: "function ccipReceive(Client.Any2EVMMessage calldata message) external virtual override onlyRouter {"
  says: "CCIP messages come in through the router only"
  for: [what, evidence-1, notes]
- id: allowed-only
  source: "0xe44bcd68f45c58f1be09261dc780ef196155d1bd"
  file: packages/dta-request-settlement/v2/DTARequestSettlementU.sol
  lines: [318, 321]
  has: "if (!isAllowed) {"
  says: "a request counts only if its sender, on its chain, is on the owner's list"
  for: [what, evidence-1, justification, notes]
- id: key-has-chain
  source: "0xe44bcd68f45c58f1be09261dc780ef196155d1bd"
  file: packages/dta-request-settlement/v2/DTARequestSettlementU.sol
  line: 121
  has: "return keccak256(abi.encode(dtaAddr, dtaChainSelector, fundAdminAddr, fundTokenId));"
  says: "the list entry names the chain"
  for: [what, evidence-1, justification, notes]
- id: mints
  source: "0xe44bcd68f45c58f1be09261dc780ef196155d1bd"
  file: packages/dta-request-settlement/v2/DTARequestSettlementU.sol
  line: 564
  has: "fundToken.mint(mintAccount, amount);"
  says: "a settled subscription mints fund shares to the address the request names"
  for: [what, notes]
- id: direct
  source: "0xe44bcd68f45c58f1be09261dc780ef196155d1bd"
  file: packages/dta-request-settlement/v2/DTARequestSettlementU.sol
  line: 287
  has: "address dtaAddr = msg.sender;"
  says: "a request contract on Ethereum calls directly, without a message"
  for: [what, justification, notes]
- id: only-two
  call: "0xd0572f71fd904c242d8998ebf6b3215964cd9632"
  fn: getAllowedDTAs(uint256)(bytes32[])
  args: [0]
  is: ["0xc666144d7c76d7d2e725507f75145aabca46fcb0bf606d88077784903807cc0b", "0x4a19e70c7202a2f6b4f003086c30935174a003755734a7636059f9476fb7f55c"]
  says: "the owner's list has two entries"
  for: [what, evidence-2, justification, notes]
- id: entry-1
  call: "0xd0572f71fd904c242d8998ebf6b3215964cd9632"
  fn: "getDTAData(bytes32)(address,uint64,address,bytes32,address,uint8,uint8,bool)"
  args: ["0xc666144d7c76d7d2e725507f75145aabca46fcb0bf606d88077784903807cc0b"]
  is: ["0xf0b22dea208cad87cce85e9b969164b80d3eb47a", "5009297550715157269", "0x26022e476ff9b5647ec405334de2416fa99ac3ba", "0x9b81d4137dc2f94fedc3d824be836bc9591a4e7e54e3658d28508005addd3ce7", "0x8f478c4ffbfe600ddfc02b22cf3b03c0afd34153", "0", "0", "true"]
  says: "entry 1 is a request contract on chain 5009297550715157269, Ethereum itself"
  for: [what, evidence-2, justification, notes]
- id: entry-2
  call: "0xd0572f71fd904c242d8998ebf6b3215964cd9632"
  fn: "getDTAData(bytes32)(address,uint64,address,bytes32,address,uint8,uint8,bool)"
  args: ["0x4a19e70c7202a2f6b4f003086c30935174a003755734a7636059f9476fb7f55c"]
  is: ["0xf0b22dea208cad87cce85e9b969164b80d3eb47a", "5009297550715157269", "0x26022e476ff9b5647ec405334de2416fa99ac3ba", "0x836a318623aea77ffd52f888cf6aab632863bc65fc1248fcbf9df7172f4ad957", "0x8f478c4ffbfe600ddfc02b22cf3b03c0afd34153", "0", "0", "true"]
  says: "entry 2 is a request contract on chain 5009297550715157269, Ethereum itself"
  for: [what, evidence-2, justification, notes]
- id: no-self-lane
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["5009297550715157269", "0xb095900fb91db00e6abd247a5a5ad1cee3f20bf7"]
  is: false
  says: "the CCIP router takes no message from Ethereum's own chain: a live off-ramp of another lane is refused for it"
  for: [justification, notes]
- id: router
  call: "0xd0572f71fd904c242d8998ebf6b3215964cd9632"
  fn: "getRouter()(address)"
  is: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  says: "the contract trusts Chainlink's CCIP router"
  for: [what, evidence-1, notes]
- id: token
  call: "0x8f478c4ffbfe600ddfc02b22cf3b03c0afd34153"
  fn: "name()(string)"
  is: "TreasuryPlus"
  says: "the fund share token is TreasuryPlus"
  for: [what, notes]
- id: minter
  call: "0x8f478c4ffbfe600ddfc02b22cf3b03c0afd34153"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6", "0xd0572f71fd904c242d8998ebf6b3215964cd9632"]
  is: true
  says: "this contract may mint it"
  for: [what, notes]
- id: supply
  call: "0x8f478c4ffbfe600ddfc02b22cf3b03c0afd34153"
  fn: "totalSupply()(uint256)"
  is: "2039750900000000000000"
  says: "2,039.75 shares exist"
  for: [notes]
- id: owner
  call: "0xd0572f71fd904c242d8998ebf6b3215964cd9632"
  fn: "owner()(address)"
  is: "0x26022e476ff9b5647ec405334de2416fa99ac3ba"
  says: "its owner is a Safe"
  for: [what, action, notes]
- id: owner-threshold
  call: "0x26022e476ff9b5647ec405334de2416fa99ac3ba"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two of the Safe's owners must agree"
  for: [notes]
- id: owner-list
  call: "0x26022e476ff9b5647ec405334de2416fa99ac3ba"
  fn: "getOwners()(address[])"
  is: ["0xc6fca463984fe9371df28160ba419484b4c04677", "0xcee571085f86623a4df7ff32e30baa313c41b5de", "0xbabb026509d60a4a4d3244ea362d28894d3a60d0"]
  says: "it has three"
  for: [notes]
- id: proxy-admin
  call: "0x0eb3babe325bef68379b125a5fbbbdbbfaae757b"
  fn: "owner()(address)"
  is: "0x26022e476ff9b5647ec405334de2416fa99ac3ba"
  says: "the same Safe owns the proxy's admin contract, so it can also change the code"
  for: [notes, upgradeable, admin]
- id: only-owner
  source: "0xe44bcd68f45c58f1be09261dc780ef196155d1bd"
  file: packages/dta-request-settlement/v2/DTARequestSettlementU.sol
  lines: [125, 135]
  has: "onlyOwner"
  says: "only the owner adds to the list"
  for: [what, evidence-2, action, notes]
- id: ccip-ecdsa
  source: "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"
  file: src/v0.8/ccip/ocr/MultiOCR3Base.sol
  line: 318
  has: "address signer = ecrecover(hashedReport, uint8(rawVs[i]) + 27, rs[i], ss[i]);"
  says: "CCIP's off-ramp accepts message reports on its signers' ECDSA signatures"
  for: [what, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LOW: nothing can be taken through the check today (the list holds two Ethereum entries, none for another chain), the router refuses Ethereum's own selector, and the owner Safe (2 of 3) is read."
  claims: "21f623989d2bb911d46f385e8acde32781dd166488440e5f1c53a473eee1c90f"
related:
- offramp-26d3681d-commit-signer-quorum
---

## What happens

This contract mints and burns shares of the TreasuryPlus fund when an approved request contract asks. A request from another chain would come by CCIP, whose messages rest on ECDSA. Today only requests on Ethereum are approved, so a forged message does nothing. The owner can approve others.

## Evidence

- [The code](https://etherscan.io/address/0xe44bcd68f45c58f1be09261dc780ef196155d1bd#code) takes CCIP messages from the router and drops any whose sender and chain aren't on the owner's list.
- [The list](https://etherscan.io/address/0xd0572f71fd904c242d8998ebf6b3215964cd9632#code) has two entries, both on Ethereum. Only the owner, a [Safe](https://etherscan.io/address/0x26022e476ff9b5647ec405334de2416fa99ac3ba), can add one.

## Reviewer notes

### Mechanism

ccipReceive (router only) decodes a request and hands it to _handleDTAMessage, which looks up keccak256(sender, source chain, fund admin, fund token) in the owner's list (lines 121, 318-321) and returns with an event when it is missing. Both entries name 0xf0b22dea on chain 5009297550715157269, Ethereum. That contract calls directHandleDTAMessage (286), where msg.sender is the proof and no signature counts. A CCIP message can't claim to come from Ethereum: the router accepts an off-ramp only for the chain it serves.

Rated LOW (exposure rubric): nothing can be taken through the check today, and the direct path serves everyone who uses the contract, so the closed one strands nobody. What reopens it: allowDTA with another chain's request contract, by the owner, a 2-of-3 Safe of ECDSA keys. A forged request could then mint shares to any address; this contract sets no limit. An attacker who forges two of the Safe's keys can open the path alone, but that is the Safe's own exposure.

### Checks

- eth_getCode at block 26,734,000: 1,115 bytes
- EIP-1967 implementation slot at block 26,734,000: 0xe44bcd68f45c58f1be09261dc780ef196155d1bd
- EIP-1967 admin slot at block 26,734,000: 0x0eb3babe325bef68379b125a5fbbbdbbfaae757b
- Sourcify and Etherscan (a Similar Match only) for 0xd0572f71fd904c242d8998ebf6b3215964cd9632: not verified; Etherscan shows only a Similar Match of 0x8f478c4ffbfe600ddfc02b22cf3b03c0afd34153, a lead
- Etherscan for 0xe44bcd68f45c58f1be09261dc780ef196155d1bd: verified, name DTARequestSettlementU
- value at block 26,734,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26734000.
- 2026-12-29: filed for #6288, from a lead by skylenet.
