---
id: ticketpayment-e8f7348d-fixed-signer
format: 2
title: Ticket payments stop if the verifier account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, payers lose the ticket payment and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe8f7348d9ba67d21c0d67b4b77c5be97dccc2c40'
  name: TicketPayment
  code: verified
  code_url: https://etherscan.io/address/0xe8f7348d9ba67d21c0d67b4b77c5be97dccc2c40#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdc9b35cd033c30f253e50c63764cbb7e0db6ee94'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Deploy a new contract with another verifier key before the current verifier account takes real code.
evidence_level: source
checks:
- id: compare
  source: '0xe8f7348d9ba67d21c0d67b4b77c5be97dccc2c40'
  file: One-Off_backend.sol
  line: 53
  has: recoverSigner(message, _signature) == verifierAddress
  says: payment requires the recovered signer to be the stored verifier
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  source: '0xe8f7348d9ba67d21c0d67b4b77c5be97dccc2c40'
  file: One-Off_backend.sol
  line: 126
  has: return ecrecover(message, v, r, s);
  says: the signature is recovered with the ecrecover precompile only
  for:
  - evidence-1
  - what
- id: ctor
  source: '0xe8f7348d9ba67d21c0d67b4b77c5be97dccc2c40'
  file: One-Off_backend.sol
  lines:
  - 30
  - 34
  has: verifierAddress = _verifierAddress;
  says: the verifier is set in the constructor
  for:
  - action
  - evidence-2
  - justification
  - what
- id: settreasury
  source: '0xe8f7348d9ba67d21c0d67b4b77c5be97dccc2c40'
  file: One-Off_backend.sol
  lines:
  - 95
  - 107
  has: function setPaymentMethod(address _paymentToken) external onlyOwner
  says: the owner functions set the treasury and payment tokens
  for:
  - evidence-2
- id: nosetter
  selector: '0xe8f7348d9ba67d21c0d67b4b77c5be97dccc2c40'
  fn: setVerifierAddress(address)
  absent: true
  says: the deployed code has no setVerifierAddress function
  for:
  - evidence-2
  - what
- id: verifier
  storage: '0xe8f7348d9ba67d21c0d67b4b77c5be97dccc2c40'
  slot: '0x3'
  is: '0x00000000000000000000000074a3f8bfeca8b2410f77a34a1a634e934b0b716c'
  says: the stored verifier is 0x74a3...716c
  for:
  - action
  - evidence-2
  - justification
  - what
- id: vcode
  code: '0x74a3f8bfeca8b2410f77a34a1a634e934b0b716c'
  is: empty
  says: the verifier account has no code at the block
  for:
  - justification
  - what
- id: vnonce
  nonce: '0x74a3f8bfeca8b2410f77a34a1a634e934b0b716c'
  is: 0
  says: the verifier has never sent a transaction; it signs off chain
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe8f7348d9ba67d21c0d67b4b77c5be97dccc2c40'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: who-sends
  source: '0xe8f7348d9ba67d21c0d67b4b77c5be97dccc2c40'
  file: 'One-Off_backend.sol'
  line: 49
  has: 'abi.encodePacked(address(this), msg.sender, nonce)'
  says: 'the signed data names the caller, so the user sends the call'
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-e8f7348d, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-115, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: TicketPayment: payment accepts a payment only if the signature recovers to one verifier address
    written in the constructor (line 33), with no setter and no ERC-1271 path. Moved to fixed-signer (PQ-17), INFORMATIONAL:
    it breaks only if the verifier''s account takes real code, and then only a new deployment fixes it. The old
    note''s owner rotation was wrong: the owner changes only the treasury, tokens and ownership. The refuter agreed
    on every part; no corrections.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: payment requires ecrecover == verifierAddress (One-Off_backend.sol:53,126), set only in the constructor (line 33); no setter in source or selectors; slot 3 holds 0x74a3...716c"
  claims: "0c7b7d3bd525fc4d6ef5f2065667c6c7ebca4597146fba6d4e70466e3ee4f7e2"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: payers need the key's signature and lose the ticket payment; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "277fffebb4241b9a07fa5573942fc138562f04b2260ebe2412698b175d94214f"
related: []
---

## What happens

This contract takes a ticket payment only with an ECDSA signature from one verifier key, set when it was deployed. No function replaces that key, so if the verifier account takes real code, every payment reverts until a new contract is deployed. Payers can't make the key vouch.

## Evidence

- [payment](https://etherscan.io/address/0xe8f7348d9ba67d21c0d67b4b77c5be97dccc2c40#code) requires the recovered signer to equal the verifier address.
- The [verifier address](https://etherscan.io/address/0x74a3f8bfeca8b2410f77a34a1a634e934b0b716c) is written only in the constructor; the owner can change the treasury and tokens, not the verifier.

## Reviewer notes

### Mechanism

payment (lines 41-89) builds the prefixed hash of (this, msg.sender, nonce), recovers it with the ecrecover builtin (line 126, all gas forwarded) and requires it to equal verifierAddress (line 53), then forwards ETH or tokens straight to the treasury (lines 68, 85). verifierAddress (slot 3) is written only in the constructor (line 33); the owner functions are setTreasury, setPaymentMethod and Ownable's transfer and renounce. The deployed selectors are payment, setTreasury, setPaymentMethod, owner, transferOwnership, renounceOwnership, processedNonces, supportedPaymentMethods and treasury: none writes the verifier. At the block the verifier 0x74a3...716c has no code and nonce 0 (never sent a transaction; it signs off chain), the owner 0xdc9b...ee94 and the treasury 0xff56...e8af are accounts without code, and the contract holds 0 ETH. Under the amended EIP-8151 only the key's own code could vouch for its signature. Payers lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or second path: payment has no code-size branch or isValidSignature call and is the only paying function (lines 41-89).
- Ruled out: a gas amount fixed in the code: recovery uses the ecrecover builtin, which forwards all gas (line 126).
- Ruled out: an owner setter for the verifier: the deployed selectors include none; setTreasury (lines 95-98) and setPaymentMethod (lines 104-107) write other slots.
- Ruled out: funds kept by the contract: receive reverts (lines 178-180) and payment forwards to the treasury; the ETH balance is 0 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
