---
id: exchange-b04ded6c-rotate-signer-before-migrating
format: 2
title: Exchange deposits stop if its quote signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves its account to real code, and an operator can replace the
  signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb04ded6cd23934f78cb8dedd948a533d0531d66a'
  name: Exchange
  code: verified
  code_url: https://etherscan.io/address/0xb04ded6cd23934f78cb8dedd948a533d0531d66a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe4bc3d251c6d4d9919cccae0da90c29935a61c7a'
value:
  usd: 277
  whose: operator
  basis: held
activity:
  txs_90d: 322
impact: liveness
action: Set a new signer with setSignerAddress before moving the signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xb04ded6cd23934f78cb8dedd948a533d0531d66a'
  file: Exchange.sol
  line: 227
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: compare
  source: '0xb04ded6cd23934f78cb8dedd948a533d0531d66a'
  file: Exchange.sol
  line: 219
  has: return recoverSigner(ethSignedMessageHash, _signature) == _signer;
  says: the recovered address is compared with the signer passed in
  for:
  - evidence-1
  - justification
  - what
- id: deposit
  source: '0xb04ded6cd23934f78cb8dedd948a533d0531d66a'
  file: Exchange.sol
  lines:
  - 1130
  - 1133
  has: signerAddress,
  says: depositExchange passes the stored signerAddress to verifySignature
  for:
  - evidence-1
  - what
- id: deposit-msg
  source: '0xb04ded6cd23934f78cb8dedd948a533d0531d66a'
  file: Exchange.sol
  line: 1142
  has: '"Signature is invalid"'
  says: a deposit whose signature does not match reverts
  for:
  - evidence-1
  - what
- id: rotate
  source: '0xb04ded6cd23934f78cb8dedd948a533d0531d66a'
  file: Exchange.sol
  lines:
  - 960
  - 961
  has: signerAddress = _address;
  says: setSignerAddress, an operator function, replaces the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyop
  source: '0xb04ded6cd23934f78cb8dedd948a533d0531d66a'
  file: Exchange.sol
  line: 119
  has: 'require(operators[msg.sender], "OwnerOperator: !operator");'
  says: operator functions are open to any listed operator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xb04ded6cd23934f78cb8dedd948a533d0531d66a'
  fn: signerAddress()(address)
  is: '0xf7cc8e287387f2b6d0141832c2f3914bb52651bf'
  says: the stored signer
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0xf7cc8e287387f2b6d0141832c2f3914bb52651bf'
  is: empty
  says: the signer has no code at the block
  for:
  - notes
- id: signer-op
  call: '0xb04ded6cd23934f78cb8dedd948a533d0531d66a'
  fn: operators(address)(bool)
  args:
  - '0xf7cc8e287387f2b6d0141832c2f3914bb52651bf'
  is: 'true'
  says: the signer is an operator
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0xb04ded6cd23934f78cb8dedd948a533d0531d66a'
  fn: owner()(address)
  is: '0xe4bc3d251c6d4d9919cccae0da90c29935a61c7a'
  says: the owner
  for:
  - evidence-2
  - justification
- id: owner-code
  code: '0xe4bc3d251c6d4d9919cccae0da90c29935a61c7a'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-op
  call: '0xb04ded6cd23934f78cb8dedd948a533d0531d66a'
  fn: operators(address)(bool)
  args:
  - '0xe4bc3d251c6d4d9919cccae0da90c29935a61c7a'
  is: 'true'
  says: the owner is an operator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  selector: '0xb04ded6cd23934f78cb8dedd948a533d0531d66a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: withdraw
  source: '0xb04ded6cd23934f78cb8dedd948a533d0531d66a'
  file: Exchange.sol
  line: 1318
  has: function withdraw(uint256 amount) external onlyOwner {
  says: the ETH held leaves only by the owner's withdraw
  for:
  - whose
- id: receiver
  source: '0xb04ded6cd23934f78cb8dedd948a533d0531d66a'
  file: Exchange.sol
  line: 1174
  has: erc20Token.transferFrom(msg.sender, adminReceiver, amountIn);
  says: deposited tokens go to adminReceiver, not to this contract
  for:
  - whose
- id: deposit-tx
  tx: '0xeeb47123ee92dc8f89b7261bccad152c99e3e59b674b2215ce17a7dfbe649d1c'
  to: '0xb04ded6cd23934f78cb8dedd948a533d0531d66a'
  ok: true
  says: a real depositExchange call to this address succeeded
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b04ded6c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-38, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Exchange: depositExchange accepts only a 30-minute quote whose ecrecover result equals the stored
    signerAddress; no ERC-1271 path and no other way to deposit. The signer and the owner (both accounts without
    code) are operators and either can replace the signer with setSignerAddress. A signer that takes real code stops
    deposits until replaced: PQ-17, INFORMATIONAL (was LOW), impact liveness; fix: replace the signer before its
    account migrates. Deposits go to adminReceiver and what the contract holds leaves only by the owner, so whose
    is operator. The old note''s SyntheticPunks reference was wrong; this address runs its own VerifySignature.recoverSigner.
    Not PQ-15: the quote is checked once, at deposit. Refuter agreed, no objection; no correction.'
- who: "reader-38"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: depositExchange requires ecrecover to equal the stored signerAddress (Exchange.sol:219, 227, 1130-1142), setSignerAddress is onlyOperator (960-961), and owner and signer are operators"
  claims: "db9e3f683e5673f3e1173edea4c33209d9004207b44eff88083b2155a8606a3f"
related: []
---

## What happens

Each deposit needs a quote signed with ECDSA by the stored signer. If the signer's account takes real code, deposits stop until an operator sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [depositExchange](https://etherscan.io/address/0xb04ded6cd23934f78cb8dedd948a533d0531d66a#code) accepts a deposit only with an ECDSA signature that recovers to signerAddress.
- The [owner](https://etherscan.io/address/0xe4bc3d251c6d4d9919cccae0da90c29935a61c7a) and the signer are both operators, and any operator can replace the signer.
- A [deposit](https://etherscan.io/tx/0xeeb47123ee92dc8f89b7261bccad152c99e3e59b674b2215ce17a7dfbe649d1c) to this contract with a signed quote succeeded.

## Reviewer notes

### Mechanism

depositExchange (lines 1122-1142) calls verifySignature with the stored signerAddress, msg.sender and the quote. verifySignature (lines 197-220) hashes the quote with the Ethereum signed-message prefix, recovers it with ecrecover (line 227) and compares the result with signerAddress. On a mismatch the deposit reverts. setSignerAddress (lines 960-961, onlyOperator) replaces the signer. At the block the signer is 0xf7cc...51bf, an account without code and with nonce 0; it is listed as an operator, as is the owner 0xe4bc...1c7a, an account without code (nonce 36). The owner can add or remove operators. Deposited tokens go straight to adminReceiver; what the contract holds leaves only by the owner's withdraw and withdrawToken. withdrawExchange (operator only) has no signature check.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: verifySignature only compares the ecrecover result, and the isValidSignature selector is absent from the code.
- Ruled out: a deposit without the signature: depositExchange is the only deposit path and requires it (lines 1130-1142).
- Ruled out: a failure with nobody migrating: the recovery uses Solidity's ecrecover with all remaining gas, and the dossier lists no replay of this code.
- Ruled out: an unset or code-holding signer: signerAddress is set and has no code at the block.
- Ruled out: the old note's SyntheticPunks.recoverSigner: this address runs the Exchange contract; its own VerifySignature.recoverSigner is the recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
