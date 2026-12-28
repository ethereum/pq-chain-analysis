---
id: paymentgateway-16dcdb97-signer-key
format: 2
title: "Payment gateway with no validator set yet"
status: confirmed
severity: MEDIUM
justification: "One forged key pays out the refund contract once a validator is listed; nothing shows that no depositor is owed."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x16dcdb978e0c466d617af028be814be6528be4dc"
  name: "PaymentGateway"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x16dcdb978e0c466d617af028be814be6528be4dc#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x6fe0cca7cafabaa52b49e8c9591bbd234aea4a3e"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Don't add a validator here; use a gateway that checks a post-quantum signature."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x16dcdb978e0c466d617af028be814be6528be4dc"
  file: "contracts/contractsv0.8/PaymentGateway.sol"
  lines: [40, 41]
  has: "require(validators.contains(_validator), \"PaymentGateway: !verify\");"
  says: "the signature is recovered with ECDSA and the signer must be in the validator set"
  for:
  - evidence-1
  - what
- id: "withdraw"
  source: "0x16dcdb978e0c466d617af028be814be6528be4dc"
  file: "contracts/contractsv0.8/PaymentGateway.sol"
  lines: [102, 124]
  has: "IRefundGateway(refundAddress).transfer(_token, _to, _amount);"
  says: "a signed withdraw calls transfer on the refund contract"
  for:
  - evidence-1
  - what
- id: "setter"
  source: "0x16dcdb978e0c466d617af028be814be6528be4dc"
  file: "contracts/contractsv0.8/PaymentGateway.sol"
  line: 164
  has: "function updateValidators(address[] memory _validators, bool _action) external onlyOwner {"
  says: "the owner adds or removes validators"
  for:
  - evidence-2
- id: "empty"
  call: "0x16dcdb978e0c466d617af028be814be6528be4dc"
  fn: "validator()(address[])"
  is: []
  says: "the validator set is empty at the block"
  for:
  - evidence-2
  - what
  - justification
  - action
- id: "owner"
  call: "0x16dcdb978e0c466d617af028be814be6528be4dc"
  fn: "owner()(address)"
  is: "0x6fe0cca7cafabaa52b49e8c9591bbd234aea4a3e"
  says: "the owner who can change the validator set"
  for:
  - evidence-2
  - justification
  - action
- id: "revert"
  call: "0x16dcdb978e0c466d617af028be814be6528be4dc"
  fn: "withdraw(address,address,uint256,bytes)"
  args: ["0xa6a1cc527d48585538b137e6abc14b2a55489d11", "0x0000000000000000000000000000000000000001", 1, "0x8511021196a1e42c0c0f9455603bfd798c8ae814b8276c5bb404493ed6b398422e5abb619bf78319a71c3f771c754cf2806a87ba143bf25c0792b158d5ec62221b"]
  from: "0x0000000000000000000000000000000000000001"
  reverts_with: "PaymentGateway: !verify"
  says: "a signed withdrawal fails the validator check today"
  for:
  - notes
  - justification
- id: "ownerlive"
  nonce: "0x6fe0cca7cafabaa52b49e8c9591bbd234aea4a3e"
  is: "49"
  says: "the owner has sent 49 transactions, so it is a live key"
  for:
  - notes
  - justification
- id: "ownercode"
  code: "0x6fe0cca7cafabaa52b49e8c9591bbd234aea4a3e"
  is: "empty"
  says: "the owner account has no code"
  for:
  - notes
  - justification
- id: "unpaused"
  call: "0x16dcdb978e0c466d617af028be814be6528be4dc"
  fn: "paused()(bool)"
  is: false
  says: "the gateway is not paused"
  for:
  - notes
  - justification
- id: "refundaddr"
  call: "0x16dcdb978e0c466d617af028be814be6528be4dc"
  fn: "refundAddress()(address)"
  is: "0xcea2bdc80decfcc5b942f31963f097b0ab077ec0"
  says: "the refund contract that pays withdrawals"
  for:
  - notes
  - justification
- id: "refundeth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xcea2bdc80decfcc5b942f31963f097b0ab077ec0"]
  is: "0"
  says: "the refund contract holds no ETH"
  for:
  - notes
  - justification
- id: "refundlwc"
  call: "0xa6a1cc527d48585538b137e6abc14b2a55489d11"
  fn: "balanceOf(address)(uint256)"
  args: ["0xcea2bdc80decfcc5b942f31963f097b0ab077ec0"]
  is: "0"
  says: "the refund contract holds no LWC, the whitelisted token"
  for:
  - notes
  - justification
- id: "waiting-read"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/f0baaad0dbed19e4e348d6274daa06848970e996/closed-paths/README.md"
  says: "the record of the count: 98 deposits and no withdrawal"
  for: [justification, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkSigner requires an ECDSA-recovered validator; validator() is empty and a signed withdraw reverts at the block; live owner can add one"
  claims: "6e5cf5a69dd31101ffdd2024a422f0e5ee99dbe7bf4df6306926c29b76291122"
- who: "skylenet:T-01a2ae05-1679-727b-ab5e-0ce56bdb4b07, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM as if open: the empty validator set is the guard, but the cited 98 deposits and no withdrawal don't show nobody is owed; the owner lists only ECDSA validators."
  claims: "297135472351e993016de3896638711275d854525d6489ee680da07870f0fd6f"
related:
- paymentgateway-16dcdb97-rotate-signer-before-migrating
---

## What happens

This gateway pays withdrawals from a refund contract when a listed validator has signed them with ECDSA. The list is empty at the block. Once the owner adds a validator, a quantum attacker who derives its key can withdraw what the refund contract holds.

## Evidence

- [withdraw](https://etherscan.io/address/0x16dcdb978e0c466d617af028be814be6528be4dc#code) recovers the signature with ECDSA and requires the signer to be in the validator set.
- [updateValidators](https://etherscan.io/address/0x16dcdb978e0c466d617af028be814be6528be4dc#code) lets the owner add or remove validators; the set is empty.

## Reviewer notes

### Mechanism

withdraw (lines 122-124) runs the checkSigner modifier (lines 38-43): it hashes the recipient, the caller, this contract, the amount and the caller's nonce, recovers the signer with OpenZeppelin ECDSA and requires validators.contains(signer). It then calls transfer on the refund contract at refundAddress (lines 102-105), which pays out. updateValidators (lines 164-166, onlyOwner) adds or removes validators. At the block the validator set is empty, so every withdrawal reverts with PaymentGateway: !verify; the owner is an account without code that has sent 49 transactions, so it can add validators and reopen the path. The contract is not paused. Rated MEDIUM (exposure rubric, step 3) as if it were open (the census on #5908): 98 accounts deposited 14,415 LWC in March 2023, and no withdrawal was ever paid. Nothing shows whether any of them is owed one; none was found who is; a record of the depositors' balances that shows nothing owed would make it LOW. The owner can only list ECDSA validators; the fix is a new gateway. The path is dormant at the block: with no validator listed a signed withdrawal reverts, and the refund contract that pays it holds no ETH and no LWC.

### Checks

- eth_getCode at block 26,700,000: 8,176 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x6fe0cca7cafabaa52b49e8c9591bbd234aea4a3e
- Sourcify for 0x16dcdb978e0c466d617af028be814be6528be4dc: verified, name PaymentGateway
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the validator set, the pause flag, the owner and the refund contract read at the block; LOW kept (exposure rubric, step 3: one known operator decides whether a key can sign).
- 2026-12-28: LOW to MEDIUM for #5908 (the census ruling on closed paths, 2026-12-28): nothing shows that no depositor is owed; none was found who is.
