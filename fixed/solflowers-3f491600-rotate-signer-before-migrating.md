---
id: solflowers-3f491600-rotate-signer-before-migrating
format: 2
title: SolFlowers presale signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3f491600e8b81805ca8e11361155a8c49b0e2be4'
  name: SolFlowers
  code: verified
  code_url: https://etherscan.io/address/0x3f491600e8b81805ca8e11361155a8c49b0e2be4#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf312133fe779fe8a2e2e66198fa3075dbab66b27'
value:
  usd: 541
  whose: operator
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the presale signer with setSignerAddress before that key's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x3f491600e8b81805ca8e11361155a8c49b0e2be4'
  file: SolFlowers.sol
  lines:
  - 1123
  - 1124
  has: signerAddress ==
  says: the stored signer is compared with the address ecrecover returns
  for:
  - evidence-1
  - justification
  - what
- id: presale-gate
  source: '0x3f491600e8b81805ca8e11361155a8c49b0e2be4'
  file: SolFlowers.sol
  lines:
  - 1158
  - 1159
  has: require(isValidAccessMessage(v, r, s), "Not whitelisted.");
  says: preSaleMint requires an active presale and a valid signature
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x3f491600e8b81805ca8e11361155a8c49b0e2be4'
  file: SolFlowers.sol
  lines:
  - 1094
  - 1095
  has: function setSignerAddress(address addr) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: only-owner
  source: '0x3f491600e8b81805ca8e11361155a8c49b0e2be4'
  file: SolFlowers.sol
  line: 71
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner admits only the owner
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x3f491600e8b81805ca8e11361155a8c49b0e2be4'
  fn: owner()(address)
  is: '0xf312133fe779fe8a2e2e66198fa3075dbab66b27'
  says: the owner at the block
  for:
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0xf312133fe779fe8a2e2e66198fa3075dbab66b27'
  min: 394
  says: the owner has sent transactions, so it is live
  for:
  - evidence-2
  - justification
- id: signer-slot
  storage: '0x3f491600e8b81805ca8e11361155a8c49b0e2be4'
  slot: '0x4'
  is: '0x0000000000000000000000008297e40d945bef69b4a81f7cabd24138167dea34'
  says: the stored signer is 0x8297e40d945bef69b4a81f7cabd24138167dea34
  for:
  - action
- id: signer-code
  code: '0x8297e40d945bef69b4a81f7cabd24138167dea34'
  is: empty
  says: the signer account has no code today, so it still signs
  for:
  - notes
- id: presale-off
  call: '0x3f491600e8b81805ca8e11361155a8c49b0e2be4'
  fn: preSaleIsActive()(bool)
  is: false
  says: the presale is closed at the block
  for:
  - evidence-3
  - what
- id: public-on
  call: '0x3f491600e8b81805ca8e11361155a8c49b0e2be4'
  fn: publicSaleIsActive()(bool)
  is: true
  says: the public sale is open at the block
  for:
  - evidence-3
  - what
- id: public-gate
  source: '0x3f491600e8b81805ca8e11361155a8c49b0e2be4'
  file: SolFlowers.sol
  lines:
  - 1170
  - 1171
  has: require(publicSaleIsActive(), "Public sale is not active.");
  says: publicSaleMint checks only that the public sale is open, with no signature
  for:
  - what
- id: presale-window
  source: '0x3f491600e8b81805ca8e11361155a8c49b0e2be4'
  file: SolFlowers.sol
  lines:
  - 1098
  - 1109
  has: function setPreSaleStart(uint32 timestamp) external onlyOwner {
  says: the owner sets both sale start times, which decide when the presale runs
  for:
  - what
- id: presale-tx
  tx: '0x67ed9eab0a5f080a1220fd309fd5bc0619a78c8ae347de8f4e0b57f67f8f7694'
  to: '0x3f491600e8b81805ca8e11361155a8c49b0e2be4'
  ok: true
  says: a presale mint to this contract succeeded in April 2022
  for:
  - evidence-3
- id: supply
  call: '0x3f491600e8b81805ca8e11361155a8c49b0e2be4'
  fn: totalSupply()(uint32)
  is: 423
  says: 423 of the 447 tokens are minted
  for:
  - notes
- id: withdraw
  source: '0x3f491600e8b81805ca8e11361155a8c49b0e2be4'
  file: SolFlowers.sol
  lines:
  - 1193
  - 1207
  has: function withdraw() external onlyOwner {
  says: the owner withdraws the whole balance to two fixed payees
  for:
  - whose
- id: payees
  source: '0x3f491600e8b81805ca8e11361155a8c49b0e2be4'
  file: SolFlowers.sol
  lines:
  - 1195
  - 1196
  has: '0xA99308B317259B7627DE0AB553E54A7E1702bb03'
  says: the first payee of the proceeds
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3f491600e8b81805ca8e11361155a8c49b0e2be4'
  is: 300000000000000000
  says: the contract holds 0.3 ETH of sale proceeds
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3f491600, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SolFlowers presale mint trusts one stored ECDSA signer that the live owner replaces with setSignerAddress;
    presale dormant since April 2022 but reopenable by the owner. Migration notice, PQ-17, re-rated LOW to INFORMATIONAL
    (a key holder must move its account to code first). Refuter agreed; no corrections.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: preSaleMint requires signerAddress == ecrecover (SolFlowers.sol:1116-1159), owner-only setSignerAddress (1094) can rotate; presale dormant but reopenable via setPreSaleStart"
  claims: "6534bc9a37382d4e07fba44b6b91b4162374ade731e3793c2927ce230b854973"
related: []
---

## What happens

Its presale mint accepts only buyers whitelisted by one stored ECDSA key, which the owner can replace. The presale is closed and anyone can mint without a signature; if the owner reopens it after that key's account takes real code, no buyer passes.

## Evidence

- [isValidAccessMessage](https://etherscan.io/address/0x3f491600e8b81805ca8e11361155a8c49b0e2be4#code) compares the stored signer with what ecrecover returns, and preSaleMint requires it.
- [setSignerAddress](https://etherscan.io/address/0x3f491600e8b81805ca8e11361155a8c49b0e2be4#code) lets the owner, an account that has sent transactions, replace the signer.
- [A presale mint](https://etherscan.io/tx/0x67ed9eab0a5f080a1220fd309fd5bc0619a78c8ae347de8f4e0b57f67f8f7694) passed the signature check in April 2022; today only the public sale is open.

## Reviewer notes

### Mechanism

preSaleMint (lines 1152-1168) requires preSaleIsActive and isValidAccessMessage. isValidAccessMessage (lines 1116-1132) hashes msg.sender, recovers the signer with ecrecover and compares it with signerAddress, stored in slot 4 (0x8297e40d945bef69b4a81f7cabd24138167dea34, no code, nonce 0, so presumed live). setSignerAddress (lines 1094-1096) is onlyOwner; the owner 0xf312133fe779fe8a2e2e66198fa3075dbab66b27 has nonce 394. The presale window (1649883600 to 1649980800, April 2022) is over: preSaleIsActive is false and publicSaleIsActive is true at the block, and publicSaleMint needs no signature. The owner can reopen the presale with setPreSaleStart and setPublicSaleStart, which also closes the public sale while the presale runs. 423 of 447 tokens are minted. If the signer's account takes real code, ecrecover returns nothing for it and every presale buyer fails until the owner sets a new key; an EIP-7702 delegation keeps working.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: isValidAccessMessage has none (lines 1116-1132).
- Ruled out: path closed for good: the owner is live (nonce 394) and setPreSaleStart and setPublicSaleStart can reopen the presale, so the path is dormant, not closed.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all gas; the dossier lists no replays.
- Ruled out: a direct path that does the same act: publicSaleMint needs no signature but is shut while a reopened presale runs (publicSaleStart in the future).
- Ruled out: withdraw pays two fixed payees with 2,300-gas transfers; that concerns the payees' own accounts, not a signature, and is not part of this notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
