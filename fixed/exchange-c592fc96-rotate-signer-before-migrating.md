---
id: exchange-c592fc96-rotate-signer-before-migrating
format: 2
title: Exchange deposits stop if its signer account moves to real code unrotated
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer account moves to real code; an operator can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc592fc965cc061618108fa6e095473eee64cd43e'
  name: Exchange
  code: verified
  code_url: https://etherscan.io/address/0xc592fc965cc061618108fa6e095473eee64cd43e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe4bc3d251c6d4d9919cccae0da90c29935a61c7a'
value:
  usd: 10
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setSignerAddress before moving the current signer account to real code.
evidence_level: source
checks:
- id: deposit
  source: '0xc592fc965cc061618108fa6e095473eee64cd43e'
  file: Exchange.sol
  lines:
  - 1284
  - 1298
  has: signerAddress,
  says: depositExchange checks the signature against the stored signerAddress
  for:
  - evidence-1
  - what
- id: compare
  source: '0xc592fc965cc061618108fa6e095473eee64cd43e'
  file: Exchange.sol
  line: 305
  has: return recoverSigner(ethSignedMessageHash, _signature) == _signer;
  says: the recovered address must equal the signer
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xc592fc965cc061618108fa6e095473eee64cd43e'
  file: Exchange.sol
  line: 313
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: setter
  source: '0xc592fc965cc061618108fa6e095473eee64cd43e'
  file: Exchange.sol
  lines:
  - 1122
  - 1123
  has: function setSignerAddress(address _address) external onlyOperator {
  says: an operator can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyop
  source: '0xc592fc965cc061618108fa6e095473eee64cd43e'
  file: Exchange.sol
  lines:
  - 122
  - 124
  has: 'require(operators[msg.sender], "OwnerOperator: !operator");'
  says: onlyOperator admits any address in the operators mapping
  for:
  - evidence-2
- id: signer
  call: '0xc592fc965cc061618108fa6e095473eee64cd43e'
  fn: signerAddress()(address)
  is: '0xf7cc8e287387f2b6d0141832c2f3914bb52651bf'
  says: the signer at the block
  for:
  - what
- id: owner
  call: '0xc592fc965cc061618108fa6e095473eee64cd43e'
  fn: owner()(address)
  is: '0xe4bc3d251c6d4d9919cccae0da90c29935a61c7a'
  says: the owner at the block
  for:
  - notes
- id: operator-owner
  call: '0xc592fc965cc061618108fa6e095473eee64cd43e'
  fn: operators(address)(bool)
  args:
  - '0xe4bc3d251c6d4d9919cccae0da90c29935a61c7a'
  is: true
  says: the owner is an operator
  for:
  - action
  - evidence-2
  - justification
- id: operator-signer
  call: '0xc592fc965cc061618108fa6e095473eee64cd43e'
  fn: operators(address)(bool)
  args:
  - '0xf7cc8e287387f2b6d0141832c2f3914bb52651bf'
  is: true
  says: the signer is itself an operator
  for:
  - action
- id: owner-live
  nonce: '0xe4bc3d251c6d4d9919cccae0da90c29935a61c7a'
  is: 36
  says: the owner has sent transactions
  for:
  - notes
- id: signer-code
  code: '0xf7cc8e287387f2b6d0141832c2f3914bb52651bf'
  is: empty
  says: the signer has no code at the block
  for:
  - notes
- id: pair
  call: '0xc592fc965cc061618108fa6e095473eee64cd43e'
  fn: getExchangeInfo(address,address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - '0xc592fc965cc061618108fa6e095473eee64cd43e'
  is: 1000000000
  says: the USDT pair used in past deposits has a nonzero rate (the first field) at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c592fc96, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Exchange: depositExchange accepts a deposit only with an ECDSA signature matching signerAddress;
    any operator can replace it with setSignerAddress. INFORMATIONAL PQ-17 notice, not LOW. Refuter agreed.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: depositExchange (Exchange.sol 1284-1305) requires ecrecover == signerAddress (lines 305, 313); setSignerAddress is onlyOperator and the live owner and signer are operators at the block"
  claims: "e1543d3675a727d83487b2c1589d97f250f11848530c931a065f89e9418e38c4"
related: []
---

## What happens

This exchange accepts a deposit only with an ECDSA signature from its stored signer, which an operator can replace. If that signer account moves to real code without being replaced, every deposit is refused; an EIP-7702 delegation keeps working.

## Evidence

- [depositExchange](https://etherscan.io/address/0xc592fc965cc061618108fa6e095473eee64cd43e#code) requires an ECDSA signature that recovers to the stored signerAddress.
- [setSignerAddress](https://etherscan.io/address/0xc592fc965cc061618108fa6e095473eee64cd43e#code) lets any operator replace the signer; the owner is an operator.

## Reviewer notes

### Mechanism

depositExchange (lines 1284-1298) calls verifySignature with the stored signerAddress; verifySignature hashes the order with the Ethereum signed-message prefix and compares recoverSigner's ecrecover result with signerAddress (lines 305, 313), reverting with 'Signature is invalid' otherwise. setSignerAddress (line 1122) is onlyOperator (lines 122-125); operators are added by the owner. At block 26,438,999 signerAddress is 0xf7cc...51bf, an account with no code and nonce 0, itself an operator; the owner 0xe4bc...1c7a is an account with no code, nonce 36, and an operator. The USDT to this contract's own pair is configured (rate 1e9), so the path is open at the block. Deposited tokens go to adminReceiver, not to this contract; withdrawExchange is operator-only and needs no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: verifySignature has none (lines 283-306).
- Ruled out: a fixed gas amount: ecrecover is called by Solidity with all gas (line 313).
- Ruled out: a direct path without the signer: depositExchange has no other branch; operators cannot deposit for a user.
- Ruled out: path closed: the signer is set, the owner is a live account (nonce 36) and an operator, and the USDT pair is configured at the block.
- Ruled out: a signature another party relies on later: the signature is checked in the same call that uses it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
