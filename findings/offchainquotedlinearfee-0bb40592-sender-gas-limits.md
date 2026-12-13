---
id: offchainquotedlinearfee-0bb40592-sender-gas-limits
format: 2
title: Fee quotes sent with tight gas limits fail once the signature check costs more
status: candidate
severity: LOW
justification: The contract passes all gas to the signature check; a sender's tight limit runs out, and a higher
  one fixes it.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0bb40592a119b09141ae783f63215c5d6012f461'
  name: OffchainQuotedLinearFee
  code: verified
  code_url: https://etherscan.io/address/0x0bb40592a119b09141ae783f63215c5d6012f461#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe95c605096a1ad38bac3e5210e145952cbdc6998'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Re-estimate the gas limit of submitQuote transactions under EIP-8151 before activation, wherever that limit
  is set.
evidence_level: onchain
checks:
- id: tx
  tx: '0x7812b50a53be6ffd4177867b42ed7a02f1d5231182cec6e6cbb882a5b8e58d14'
  to: '0x0bb40592a119b09141ae783f63215c5d6012f461'
  ok: true
  says: a real submitQuote sent to this contract in block 26,409,890 succeeded
  for:
  - action
  - evidence-1
  - justification
  - what
- id: submit
  source: '0x0bb40592a119b09141ae783f63215c5d6012f461'
  file: contracts/libs/AbstractOffchainQuoter.sol
  line: 103
  has: _verifyQuoteSigner(sq, signature);
  says: submitQuote verifies the quote's signature before storing it
  for:
  - action
  - evidence-2
  - what
- id: open
  source: '0x0bb40592a119b09141ae783f63215c5d6012f461'
  file: contracts/libs/AbstractOffchainQuoter.sol
  lines:
  - 84
  - 103
  has: if (sq.submitter != address(0) && msg.sender != sq.submitter) {
  says: before the signature, submitQuote checks only the quote's own times and submitter, with no pause or owner
    gate
  for:
  - what
- id: recover
  source: '0x0bb40592a119b09141ae783f63215c5d6012f461'
  file: contracts/libs/AbstractOffchainQuoter.sol
  line: 177
  has: address signer = ECDSA.recover(digest, signature);
  says: each submission recovers one signer with ECDSA
  for:
  - evidence-2
  - what
- id: match
  source: '0x0bb40592a119b09141ae783f63215c5d6012f461'
  file: contracts/libs/AbstractOffchainQuoter.sol
  line: 178
  has: if (!isQuoteSigner(signer)) revert InvalidSigner();
  says: the recovered address must be in the stored signer set
  for:
  - what
- id: ecrecover
  source: '0x0bb40592a119b09141ae783f63215c5d6012f461'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: OpenZeppelin 4.9.0 ECDSA calls the ecrecover builtin, which names no gas amount
  for:
  - evidence-2
  - justification
  - what
- id: allgas
  bytecode: '0x0bb40592a119b09141ae783f63215c5d6012f461'
  has: 60019060a0016020604051602081039080840390855afa
  says: the call to precompile 1 is compiled as GAS STATICCALL, so it passes on the gas that is left
  for:
  - action
  - evidence-2
  - justification
- id: signers
  call: '0x0bb40592a119b09141ae783f63215c5d6012f461'
  fn: quoteSigners()(address[])
  is:
  - '0x6bb7818bbe8d88094cf3620e58bc6bbed542b867'
  - '0xed1829805de615eefc7303766d395ea0a1b2b04d'
  says: two quote signers are stored at the block
  for:
  - what
- id: quote
  call: '0x0bb40592a119b09141ae783f63215c5d6012f461'
  fn: quotes(uint32,bytes32)(uint256,uint256,uint48,uint48)
  args:
  - 4663
  - '0x00000000000000000000000093240ad82ca750da33de564f8dce8ebeb5885822'
  is:
  - 0
  - 1
  - 1794619163
  - 281474976710655
  says: the standing quote that tx 0x7812b50a submitted is stored at the block
  for:
  - what
- id: token
  call: '0x0bb40592a119b09141ae783f63215c5d6012f461'
  fn: token()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the fee token is USDC
  for:
  - what
- id: stored
  source: '0x0bb40592a119b09141ae783f63215c5d6012f461'
  file: contracts/token/fees/OffchainQuotedLinearFee.sol
  line: 255
  has: if (sq.expiry > 0 && uint48(block.timestamp) <= sq.expiry) {
  says: a standing quote already stored applies until it expires
  for:
  - what
- id: fallback
  source: '0x0bb40592a119b09141ae783f63215c5d6012f461'
  file: contracts/token/fees/OffchainQuotedLinearFee.sol
  line: 196
  has: return _singleQuote(_computeLinearFee(maxFee, halfAmount, _amount));
  says: with no matching quote, the fee is the immutable linear fee
  for:
  - what
- id: claim
  source: '0x0bb40592a119b09141ae783f63215c5d6012f461'
  file: contracts/token/fees/BaseFee.sol
  line: 58
  has: function claim(address beneficiary) external onlyOwner {
  says: collected fees leave only by the owner's claim
  for:
  - whose
- id: owner
  call: '0x0bb40592a119b09141ae783f63215c5d6012f461'
  fn: owner()(address)
  is: '0xe95c605096a1ad38bac3e5210e145952cbdc6998'
  says: the owner is 0xe95c...6998
  for:
  - whose
- id: owner-code
  code: '0xe95c605096a1ad38bac3e5210e145952cbdc6998'
  is: empty
  says: the owner is an account with no code at the block
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0bb40592a119b09141ae783f63215c5d6012f461'
  is: 0
  says: the contract holds no USDC at the block
  for:
  - whose
- id: sender
  code: '0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the sender of tx 0x7812b50a holds an EIP-7702 delegation at the block, not real code
  for:
  - notes
- id: add
  source: '0x0bb40592a119b09141ae783f63215c5d6012f461'
  file: contracts/token/fees/OffchainQuotedLinearFee.sol
  line: 144
  has: function addQuoteSigner(address _signer) external onlyOwner {
  says: the owner can add a quote signer
  for:
  - notes
- id: remove
  source: '0x0bb40592a119b09141ae783f63215c5d6012f461'
  file: contracts/token/fees/OffchainQuotedLinearFee.sol
  line: 148
  has: function removeQuoteSigner(address _signer) external onlyOwner {
  says: the owner can remove a quote signer
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-0bb40592, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: USDC fee contract with signed quotes: submitQuote recovers one of two stored signers with all remaining
    gas and is open at the block. A real submission (0x7812b50a) used 88,235 of its 89,168 gas, 933 to spare against
    the 3,100 a cold recovery adds under EIP-8151. PQ-18 LOW, a candidate: the row''s dossier lists no replay, so
    the card rests on the transaction''s gas figures and asks for the replay runs. Fix: senders re-estimate their
    gas limit. The signers'' own migration notice has no row at this address. No correction by the reader. Refuter
    agreed.'
- who: "reader-58"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: tx 0x7812b50a used 88,235 of 89,168 gas, 933 spare against 3,100 more for a cold recovery; submitQuote forwards all gas, no pause or owner gate; candidate, replay asked for"
  claims: "e77e211c395a6565554302ed480f88699bc363e2dc9082ecedfeabc4950a82c1"
related: [offchainquotedlinearfee-0bb40592-rotate-signer-before-migrating]
---

## What happens

This USDC fee contract stores a fee quote signed by one of its two stored signers; submissions are open at the block. A real submission used 88,235 of its 89,168 gas limit; its signature check costs up to 3,100 more under EIP-8151. One that runs out of gas stores nothing; the earlier fee stays.

## Evidence

- [A real quote submission](https://etherscan.io/tx/0x7812b50a53be6ffd4177867b42ed7a02f1d5231182cec6e6cbb882a5b8e58d14) used 88,235 of its 89,168 gas limit: 933 to spare, less than the 3,100 more its signature check can cost under EIP-8151.
- [submitQuote](https://etherscan.io/address/0x0bb40592a119b09141ae783f63215c5d6012f461#code) recovers the quote's signer with ECDSA, with no gas amount of its own, before it stores the quote.

## Reviewer notes

### Mechanism

submitQuote (0x33ef6c65, AbstractOffchainQuoter.sol lines 84-117) checks the quote's times and optional submitter, then _verifyQuoteSigner (lines 161-179) recovers the signer of the EIP-712 digest with OpenZeppelin 4.9.0 ECDSA.recover (ECDSA.sol line 139, the ecrecover builtin, compiled as one GAS STATICCALL to precompile 1) and reverts InvalidSigner unless it is in the stored set. It makes no other external call. Tx 0x7812b50a (block 26,409,890) is a direct submitQuote call from 0xa7ec...d9ba, the submitter its quote names: gas limit 89,168, gas used 88,235, 933 left. It stored a standing quote for destination 4663 and recipient 0x9324...5822 (maxFee 0, halfAmount 1, expiry the uint48 maximum). Neither stored signer is the sender or this contract and the transaction has no access list, so the recovered account is cold and EIP-8151 charges 3,100 more, above the 933 left. A submission that runs out of gas reverts and stores nothing; quoteTransferRemote then uses an unexpired stored quote, else the immutable linear fee (OffchainQuotedLinearFee.sol lines 255, 196). The owner, an account with no code, adds and removes signers (lines 144-150).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the one call to precompile 1 is the ecrecover builtin, compiled with the GAS opcode, so the sender's limit decides.
- Ruled out: another signed step in tx 0x7812b50a: it is a direct call with one signature, and submitQuote calls nothing but the precompile. The sender holds an EIP-7702 delegation at the block, which does not run for a transaction the account sends itself.
- Ruled out: a closed or dormant path: submitQuote has no pause and no owner gate (lines 84-103), two signers are stored, and the quote of tx 0x7812b50a is in storage at the block.
- Ruled out: the signers' migration notice (a signer whose account takes real code is refused; the owner can replace signers): a separate notice, not folded in here; this address has no row for it.
- Ruled out: who relies on the fee: the route that names this contract its fee recipient is not identified (only logs or a search would show it), so the card names none.

### Questions

- No replay of tx 0x7812b50a53be6ffd4177867b42ed7a02f1d5231182cec6e6cbb882a5b8e58d14 is in this row's dossier (the dossier of 0xb6401e9e lists it under the family: today 88,235 gas, eip8151 out of gas, no eip8151_more_gas run). Please add its today, eip8151 and eip8151_more_gas runs so the card can show it fails as sent and succeeds with more gas, and give the extra gas it used.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
