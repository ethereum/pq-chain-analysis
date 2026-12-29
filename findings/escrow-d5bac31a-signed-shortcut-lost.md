---
id: escrow-d5bac31a-signed-shortcut-lost
format: 2
title: "Escrow traders whose accounts take real code lose the signed calls"
status: confirmed
severity: INFORMATIONAL
justification: "Only the trader's own move to real code stops its signatures; the same act stays open to it by a direct call."
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0xd5bac31a10b8938dd47326f01802fa23f1032aee"
  name: "Escrow"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd5bac31a10b8938dd47326f01802fa23f1032aee#code
  proxy_of: "0x727bf4baed69265bbafd39f0ab6e508f6fa118a7"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 6
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Tell traders whose accounts take real code to call the escrow directly; every signed function has a direct form."
evidence_level: source
checks:
- id: pay-signed
  source: "0x727bf4baed69265bbafd39f0ab6e508f6fa118a7"
  file: "Escrow.sol"
  line: 2137
  has: "address sender = _recoverAddress(_getSignHash(paySignHash(_escrowId)), _signature);"
  says: "the signed pay takes the buyer from an ECDSA signature"
  for: [what, evidence-1, notes]
- id: pay-buyer
  source: "0x727bf4baed69265bbafd39f0ab6e508f6fa118a7"
  file: "Escrow.sol"
  line: 2085
  has: "require(trx.buyer == _sender, \"Only the buyer can invoke this function\");"
  says: "and it must be the buyer of the trade"
  for: [evidence-1, justification, notes]
- id: pay-direct
  source: "0x727bf4baed69265bbafd39f0ab6e508f6fa118a7"
  file: "Escrow.sol"
  lines: [2097, 2098]
  has: "_pay(msg.sender, _escrowId);"
  says: "the direct pay takes the caller"
  for: [what, evidence-2, justification, action, notes]
- id: case-signed
  source: "0x727bf4baed69265bbafd39f0ab6e508f6fa118a7"
  file: "Escrow.sol"
  line: 2361
  has: "address senderAddress = _recoverAddress(_getSignHash(openCaseSignHash(_escrowId, _motive)), _signature);"
  says: "openCase has a signed form"
  for: [what, evidence-1, notes]
- id: case-direct
  source: "0x727bf4baed69265bbafd39f0ab6e508f6fa118a7"
  file: "Escrow.sol"
  line: 2324
  has: "require(trx.buyer == msg.sender || trx.seller == msg.sender"
  says: "and a direct one for the buyer and the seller"
  for: [what, evidence-2, justification, action, notes]
- id: create-signed
  source: "0x727bf4baed69265bbafd39f0ab6e508f6fa118a7"
  file: "Escrow.sol"
  line: 1976
  has: "address payable _buyer = userStore.addOrUpdateUser(_signature, _contactData, _location, _username, _nonce);"
  says: "createEscrow can take the buyer from a signature"
  for: [what, notes]
- id: create-direct
  source: "0x727bf4baed69265bbafd39f0ab6e508f6fa118a7"
  file: "Escrow.sol"
  line: 1947
  has: "userStore.addOrUpdateUser(msg.sender, _contactData, _location, _username);"
  says: "or from the caller"
  for: [what, evidence-2, justification, action, notes]
- id: allowed
  call: "0x61fbacebcef64e726ff5b848da5dff0c44c199f5"
  fn: "allowedContracts(address)(bool)"
  args: ["0xd5bac31a10b8938dd47326f01802fa23f1032aee"]
  is: true
  says: "the user store accepts this escrow, so the direct form works here"
  for: [what, evidence-2, justification, action, notes]
- id: seller
  source: "0x727bf4baed69265bbafd39f0ab6e508f6fa118a7"
  file: "Escrow.sol"
  line: 2031
  has: "require(transactions[_escrowId].seller == _from"
  says: "what the escrow holds was paid in by sellers"
  for: [whose, notes]
- id: paused
  call: "0xd5bac31a10b8938dd47326f01802fa23f1032aee"
  fn: "paused()(bool)"
  is: true
  says: "the escrow is paused"
  for: [what, notes]
- id: owner
  call: "0xd5bac31a10b8938dd47326f01802fa23f1032aee"
  fn: "owner()(address)"
  is: "0x35f7c96c392cd70ca5dbaedb2005a946a82e8a95"
  says: "the owner"
  for: [notes]
- id: owner-safe
  call: "0x35f7c96c392cd70ca5dbaedb2005a946a82e8a95"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "the owner is a Safe that needs two signatures"
  for: [notes]
- id: logic
  storage: "0xd5bac31a10b8938dd47326f01802fa23f1032aee"
  slot: "0xc5f16f0fcc639fa48a6947836d9850f504798523bf8c9a3a87d5876cf622bcf7"
  is: "0x000000000000000000000000727bf4baed69265bbafd39f0ab6e508f6fa118a7"
  says: "slot 0xc5f16f0f… holds the code the proxy runs"
  for: [proxy_of, notes]
- id: update
  source: "0x727bf4baed69265bbafd39f0ab6e508f6fa118a7"
  file: "Escrow.sol"
  line: 1838
  has: "function updateCode(address newCode) public onlyOwner {"
  says: "the owner can switch the proxy to other code"
  for: [upgradeable, notes]
- id: held-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xd5bac31a10b8938dd47326f01802fa23f1032aee"]
  is: "3967000000000000"
  says: "the escrow holds 0.003967 ETH, all of the value"
  for: [whose, notes]
- id: fees-held
  call: "0xd5bac31a10b8938dd47326f01802fa23f1032aee"
  fn: "feeTokenBalances(address)(uint256)"
  args: ["0x0000000000000000000000000000000000000000"]
  is: "256480000000000"
  says: "0.000256 ETH of it, 6.5%, are the operator's fees; the rest is trades"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Each signed escrow function has a direct form (pay-direct, case-direct, create-direct, allowed); whose=mixed is named by seller, held-eth and fees-held (sellers' deposits and 6.5% operator fees)."
  claims: "d4278a70dffeff8f01c75b14a2d2e2e37c7d2e0812e7eea0a12ddf4863f724fd"
related: []
---

## What happens

Traders of this escrow can mark a trade paid, open a dispute or open a trade by an ECDSA signature someone else submits, or by a direct call. A trader whose account takes real code loses the signed way; an EIP-7702 delegation keeps working. The escrow is paused at this block.

## Evidence

- pay and openCase in [the code](https://etherscan.io/address/0x727bf4baed69265bbafd39f0ab6e508f6fa118a7#code) have a signed form, which must recover the buyer or the seller.
- Each has a direct form, and [the user store](https://etherscan.io/address/0x61fbacebcef64e726ff5b848da5dff0c44c199f5) lets a buyer open a trade here directly.

## Reviewer notes

### Mechanism

The proxy runs 0x727bf4baed69265bbafd39f0ab6e508f6fa118a7. pay (line 2136), openCase (line 2355) and createEscrow (line 1965) recover their sender from a signature; createAndFund takes the buyer from one too. pay (line 2097), openCase (line 2320) and createEscrow (line 1938) do the same for the caller. release, cancel and withdraw_emergency take only direct calls, so no money leaves by a signature.

### Checks

- eth_getCode at block 26,732,540: 289 bytes
- EIP-1822 slot at block 26,732,540: 0x727bf4baed69265bbafd39f0ab6e508f6fa118a7
- EIP-1967 admin slot empty and no upgrade function in the implementation; upgradeable left empty
- Sourcify for 0xd5bac31a10b8938dd47326f01802fa23f1032aee: verified, name Proxy
- Sourcify for 0x727bf4baed69265bbafd39f0ab6e508f6fa118a7: verified, name Escrow
- value at block 26,732,540: 0.00 ETH + 0 priced tokens = $6
- The implementation has an entry of its own, `escrow-727bf4ba-entry-by-own-signature-only`. It isn't the same issue: the user store refuses the implementation, so there only a signature opens a trade. Here the direct form works.
- The contract holds 0.004 ETH, paid in by sellers.
- Whose it is: sellers paid in the ETH; 6.5% of it is counted as the operator's fees.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: `whose` filled in, with checks (#6427).
