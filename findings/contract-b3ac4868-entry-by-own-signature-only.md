---
id: contract-b3ac4868-entry-by-own-signature-only
format: 2
title: Payers whose accounts take real code can no longer authorise USDC charges
status: candidate
severity: INFORMATIONAL
justification: 'A migration notice: payers lose signed charges only by moving their own accounts to real code.'
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb3ac486895168d5782f314aebf1e146f1473e863'
  code: bytecode
  code_url: https://etherscan.io/address/0xb3ac486895168d5782f314aebf1e146f1473e863#code
  copies: 2
  family: 845816b555b91e526d21ef89fa35c29d
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Offer payers whose accounts will take real code another way to authorise charges, such as a new contract
  that asks ERC-1271.
evidence_level: bytecode
checks:
- id: code-self
  code: '0xb3ac486895168d5782f314aebf1e146f1473e863'
  is: contract
  bytes: 4105
  says: the address holds the 4,105-byte runtime read here
  for:
  - evidence-2
- id: disp
  bytecode: '0xb3ac486895168d5782f314aebf1e146f1473e863'
  has: 60003560e01c80633013ce291461005c57806361d027b31461007a57806397aba7f914610098578063e3d8bb5d146100c8578063fdd218c9146100f8575b600080fd
  says: the dispatcher compares five selectors and reverts on anything else
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-charge
  selector: '0xb3ac486895168d5782f314aebf1e146f1473e863'
  fn: charge(address,uint256,uint256,uint256,bytes)
  says: charge is a function of the contract
  for:
  - evidence-1
  - evidence-2
  - what
- id: sel-total
  selector: '0xb3ac486895168d5782f314aebf1e146f1473e863'
  fn: totalCharged(address)
  says: totalCharged is a function of the contract
  for:
  - evidence-2
- id: sel-recover
  selector: '0xb3ac486895168d5782f314aebf1e146f1473e863'
  fn: recoverSigner(bytes32,bytes)
  says: recoverSigner is a function of the contract
  for:
  - evidence-2
- id: deadline
  bytecode: '0xb3ac486895168d5782f314aebf1e146f1473e863'
  has: 5b824211156102e657
  says: charge reverts when the block time is past the deadline argument
  for:
  - what
- id: str-expired
  bytecode: '0xb3ac486895168d5782f314aebf1e146f1473e863'
  has: 5369676e61747572652065787069726564
  says: the revert text 'Signature expired'
  for:
  - notes
- id: limit
  bytecode: '0xb3ac486895168d5782f314aebf1e146f1473e863'
  has: 5b8385600260008973ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168152602001908152602001600020546103329190610d5a565b111561037357
  says: charge reverts when totalCharged[payer] plus the amount exceeds the signed limit
  for:
  - what
- id: str-limit
  bytecode: '0xb3ac486895168d5782f314aebf1e146f1473e863'
  has: 45786365656473206c696d6974
  says: the revert text 'Exceeds limit'
  for:
  - notes
- id: pack
  bytecode: '0xb3ac486895168d5782f314aebf1e146f1473e863'
  has: 5b600086858560405160200161038a93929190610e6356
  says: charge packs the payer, limit and deadline arguments into the signed hash
  for:
  - evidence-1
  - what
- id: prefix
  bytecode: '0xb3ac486895168d5782f314aebf1e146f1473e863'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the hash is wrapped in the Ethereum Signed Message prefix
  for:
  - evidence-1
  - what
- id: ecrec
  bytecode: '0xb3ac486895168d5782f314aebf1e146f1473e863'
  has: 5b600186828585604051600081526020016040526040516102549493929190610ca9565b6020604051602081039080840390855afa
  says: the signature is recovered by a STATICCALL to precompile 0x01 with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0xb3ac486895168d5782f314aebf1e146f1473e863'
  has: 5b90508873ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161461048d57
  says: the recovered address must equal the payer argument, else charge reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: str-invalid
  bytecode: '0xb3ac486895168d5782f314aebf1e146f1473e863'
  has: 496e76616c6964207369676e6174757265
  says: the revert text 'Invalid signature'
  for:
  - evidence-1
- id: store
  bytecode: '0xb3ac486895168d5782f314aebf1e146f1473e863'
  has: 5b87600260008b73ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060008282546104dc9190610d5a565b925050819055
  says: charge adds the amount to totalCharged[payer]
  for:
  - what
- id: tf
  bytecode: '0xb3ac486895168d5782f314aebf1e146f1473e863'
  has: 5b6000806323b872dd60e01b
  says: the charge moves tokens with transferFrom
  for:
  - what
- id: no1271
  bytecode: '0xb3ac486895168d5782f314aebf1e146f1473e863'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271-shifted
  bytecode: '0xb3ac486895168d5782f314aebf1e146f1473e863'
  has: 0b135d3f
  absent: true
  says: nor its one-bit-shifted form
  for:
  - evidence-1
  - what
- id: no1271-legacy
  bytecode: '0xb3ac486895168d5782f314aebf1e146f1473e863'
  has: 20c13b0b
  absent: true
  says: nor the legacy isValidSignature(bytes,bytes) selector
  for:
  - evidence-1
  - what
- id: token
  call: '0xb3ac486895168d5782f314aebf1e146f1473e863'
  fn: paymentToken()(address)
  args: []
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the charged token is the USDC contract
  for:
  - evidence-2
  - evidence-3
  - what
- id: treasury
  call: '0xb3ac486895168d5782f314aebf1e146f1473e863'
  fn: treasury()(address)
  args: []
  is: '0x84bf3ebf25eaf1e11895d4db44b6263d74223d43'
  says: the treasury that receives charges
  for:
  - evidence-2
  - evidence-3
  - what
- id: usdc-sym
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: symbol()(string)
  args: []
  is: USDC
  says: the token's symbol is USDC
  for:
  - what
- id: usdc-paused
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: paused()(bool)
  args: []
  is: false
  says: USDC is not paused at the block
  for:
  - evidence-3
- id: bl-self
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: isBlacklisted(address)(bool)
  args:
  - '0xb3ac486895168d5782f314aebf1e146f1473e863'
  is: false
  says: USDC does not blacklist this contract
  for:
  - evidence-3
- id: bl-treas
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: isBlacklisted(address)(bool)
  args:
  - '0x84bf3ebf25eaf1e11895d4db44b6263d74223d43'
  is: false
  says: USDC does not blacklist the treasury
  for:
  - evidence-3
- id: event
  bytecode: '0xb3ac486895168d5782f314aebf1e146f1473e863'
  has: 7f6eb3b9e9b53f6121601ca14ab3aa367f50ddeb99803e39f569b28817dff1292d
  says: charge emits this contract's Charged(address,uint256,uint256) event, its record of a charge
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b3ac4868, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Re-rated from LOW to INFORMATIONAL PQ-21 (candidate): Payers whose accounts take real code can no
    longer authorise USDC charges. The refuter agreed and the card check accepted. Moved to entry-by-own-signature-only:
    no direct call does what charge does (the triage entry''s SyntheticPunks template did not match this code).'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Dispatcher bytes show only five selectors; charge recovers via 0x01, compares to payer, no ERC-1271 bytes; USDC unpaused, no blacklist: entry by own signature only, live"
  claims: "47be07fbb5c26f01b2335fb985425247805da3bcb3105e8aa3b98bd246d779ba"
related: []
---

## What happens

It moves a payer's USDC to a fixed treasury, up to a limit and deadline the payer signed with ECDSA. No direct call or ERC-1271 path does the same, so a payer whose account takes real code can no longer pay here. An EIP-7702 delegation keeps working.

## Evidence

- [charge](https://etherscan.io/address/0xb3ac486895168d5782f314aebf1e146f1473e863#code) recovers who signed the payer, limit and deadline, and reverts unless it is the payer; it asks no ERC-1271.
- The [code](https://etherscan.io/address/0xb3ac486895168d5782f314aebf1e146f1473e863#code) has five functions: three getters, recoverSigner and charge. None pauses it or changes the token or treasury.
- Charges can run at this block: [USDC](https://etherscan.io/token/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48) is not paused and blacklists neither this contract nor its treasury.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode (hash matches the scaffold's). The dispatcher has five selectors: paymentToken() (slot 0), treasury() (slot 1), recoverSigner(bytes32,bytes), totalCharged(address) (mapping at slot 2) and charge(address,uint256,uint256,uint256,bytes). charge(payer, amount, limit, deadline, sig) requires block.timestamp <= deadline ('Signature expired') and totalCharged[payer] + amount <= limit ('Exceeds limit'); hashes abi.encodePacked(payer, limit, deadline) under the Ethereum Signed Message prefix; recovers it through precompile 0x01 with all remaining gas; requires the result to equal payer ('Invalid signature'); adds amount to totalCharged[payer]; then SafeERC20 transferFrom(payer, treasury, amount) on paymentToken, and emits Charged(payer, amount, total). Any sender may call charge; the payer's signature is the only authorisation. No function writes slots 0 or 1, and none pauses the contract.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a gas amount fixed in the code: the recovery STATICCALL forwards GAS (bytecode 0x231-0x265).
- Ruled out: a direct twin (PQ-19): no function charges or credits a payer without the payer's signature. A payer can send USDC to the treasury itself, but that writes neither totalCharged (the signed limit's counter) nor this contract's Charged event, which only charge emits; so it is not the same act here.
- Ruled out: a signature another party relies on (PQ-15): a payer can already take back what the operator relies on without migrating, by revoking its USDC allowance or moving its USDC, so migrating adds nothing.
- Ruled out: ERC-1271: neither 0x1626ba7e, its one-bit-shifted form 0x0b135d3f, nor the legacy 0x20c13b0b is in the code.
- Ruled out: an implementation used by proxies: the address was set up at its own address with its token and treasury in slots 0 and 1, and has no initializer.
- Ruled out: the earlier entry's reading as a SyntheticPunks-style claim (a template match): the code is a USDC charge contract; its upgradeable: no and two copies stand.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
