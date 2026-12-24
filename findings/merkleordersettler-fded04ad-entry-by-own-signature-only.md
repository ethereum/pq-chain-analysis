---
id: merkleordersettler-fded04ad-entry-by-own-signature-only
format: 2
title: Merkle order makers whose accounts take real code can no longer sign orders
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the matching engine sends and earns nothing, so no-vouch stays."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfded04ad91903c20a17eb4a1409c5ebf6efe4e8a'
  name: MerkleOrderSettler
  code: verified
  code_url: https://etherscan.io/address/0xfded04ad91903c20a17eb4a1409c5ebf6efe4e8a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x65d072964af7ddbc25cdb726a97b4d1a04a32242'
value:
  usd: 67
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell makers whose accounts take real code to approve a separate signing key with setApprovalForAll; an EIP-7702
  delegation still works.
evidence_level: source
checks:
- id: recover
  source: '0xfded04ad91903c20a17eb4a1409c5ebf6efe4e8a'
  file: src/MerkleOrderSettler.sol
  line: 317
  has: address signer = ECDSA.recover(orderHash, _signature);
  says: _confirmSignature recovers the order's signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xfded04ad91903c20a17eb4a1409c5ebf6efe4e8a'
  file: src/MerkleOrderSettler.sol
  lines:
  - 320
  - 322
  has: if (signer == _order.maker) {
  says: the order passes when the recovered signer is the maker named in the order
  for:
  - evidence-1
  - justification
  - what
- id: swapper
  source: '0xfded04ad91903c20a17eb4a1409c5ebf6efe4e8a'
  file: src/MerkleOrderSettler.sol
  lines:
  - 325
  - 329
  has: if (authorizedSwappers[_order.maker][signer]) {
  says: otherwise it passes only when the recovered signer is a swapper the maker approved, else it fails
  for:
  - action
  - evidence-1
  - what
- id: approve
  source: '0xfded04ad91903c20a17eb4a1409c5ebf6efe4e8a'
  file: src/MerkleOrderSettler.sol
  lines:
  - 354
  - 355
  has: authorizedSwappers[msg.sender][_swapper] = isApproved;
  says: a maker approves a swapper by a direct call, with no signature
  for:
  - action
- id: gate-src
  source: '0xfded04ad91903c20a17eb4a1409c5ebf6efe4e8a'
  file: src/MerkleOrderSettler.sol
  lines:
  - 275
  - 281
  has: '|| orderMatchingEngine[msg.sender],'
  says: settle runs only for address(0), a simulation, or an enabled order matching engine
  for:
  - evidence-2
  - justification
  - what
- id: enable
  source: '0xfded04ad91903c20a17eb4a1409c5ebf6efe4e8a'
  file: src/MerkleOrderSettler.sol
  lines:
  - 368
  - 369
  has: function updateOrderMatchingEngine(address _orderMatchingEngine, bool status) public onlyOwner {
  says: only the owner enables or disables order matching engines
  for:
  - evidence-2
- id: pull
  source: '0xfded04ad91903c20a17eb4a1409c5ebf6efe4e8a'
  file: src/MerkleOrderSettler.sol
  line: 190
  has: vars.tokenIn.transferFrom(vars.order.maker, vars.taker, vars.amountIn);
  says: a settled order pulls the maker's input tokens from the maker's wallet to the taker
  for:
  - evidence-2
  - what
- id: settle-sel
  selector: '0xfded04ad91903c20a17eb4a1409c5ebf6efe4e8a'
  fn: settle((address,address,uint256,address,uint256,uint256,bool),bytes,address,bytes,uint256,uint256)
  says: the signed settle function is in the runtime code
  for:
  - evidence-2
- id: gate-probe
  call: '0xfded04ad91903c20a17eb4a1409c5ebf6efe4e8a'
  data: '0xbc84af3400000000000000000000000011111111111111111111111111111111111111110000000000000000000000002222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000000100000000000000000000000033333333333333333333333333333333333333330000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000180000000000000000000000000444444444444444444444444444444444444444400000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: Only OME
  says: settle from an address that is not an enabled engine reverts Only OME at the block
  for:
  - evidence-2
  - what
  - justification

- id: owner
  call: '0xfded04ad91903c20a17eb4a1409c5ebf6efe4e8a'
  fn: owner()(address)
  is: '0x65d072964af7ddbc25cdb726a97b4d1a04a32242'
  says: the owner that enables order matching engines
  for:
  - evidence-2
- id: owner-eoa
  code: '0x65d072964af7ddbc25cdb726a97b4d1a04a32242'
  is: empty
  says: the owner holds no code at the block
  for:
  - notes
- id: no-1271
  bytecode: '0xfded04ad91903c20a17eb4a1409c5ebf6efe4e8a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfded04ad91903c20a17eb4a1409c5ebf6efe4e8a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: transfer-line
  source: '0xfded04ad91903c20a17eb4a1409c5ebf6efe4e8a'
  file: src/MerkleOrderSettler.sol
  line: 190
  has: vars.tokenIn.transferFrom(vars.order.maker, vars.taker, vars.amountIn);
  says: settle moves the maker's tokens to the taker and pays the engine nothing
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-189, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MerkleOrderSettler: settle, sent only by an enabled order matching engine, moves a maker''s tokens
    only if the order''s EIP-712 ECDSA signer (with expiration) is the maker or a swapper the maker approved; no
    ERC-1271 path. PQ-21, INFORMATIONAL, liveness. Kept in findings/ with unfixed: no-vouch under the lead''s 2026-12-21
    15:00 interim on #209: the maker loses and the engine sends the checking call, which the card''s gate check
    names. A maker with real code can still approve a separate signing key by a direct setApprovalForAll call; that
    is another key, not the maker''s own signature, so the card stands. Corrected after the refuter, who was unsure:
    what-1 and evidence-2 now say an enabled order matching engine (the constructor enabled the deployer), and the
    card asks which engines are enabled, which only logs show. Stays a candidate with that question and the one
    on whose ETH it holds.'
- who: "reader-189"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: settle is engine-only and needs the EIP-712 order signer to be the maker or its swapper, no 1271; checks re-read ok; candidate with its engine and ETH questions; PQ-21 no-vouch per interim"
  claims: "842bd936bc04b560f4827c4ee85e3a9f2b2ff877588b74e158fa037303c3785c"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the matching engine sends and earns nothing, so no-vouch stays.; checks re-ran on the node at the block"
  claims: "d2bb1aa81435b0808be842353cdc227c448784a259483f42bc4f6dbddc76636e"
related: []
---

## What happens

An enabled order matching engine sends settle; it moves the maker's tokens only if the order's ECDSA signer is the maker or a swapper the maker approved. The engine earns nothing, so the maker cannot vouch in its call. An EIP-7702 delegation still works.

## Evidence

- [The order check](https://etherscan.io/address/0xfded04ad91903c20a17eb4a1409c5ebf6efe4e8a#code) accepts an ECDSA signer that is the maker or a swapper the maker approved; there is no ERC-1271 path.
- [settle](https://etherscan.io/address/0xfded04ad91903c20a17eb4a1409c5ebf6efe4e8a#code) refuses callers that are not an enabled order matching engine and pulls the maker's input tokens from the maker's own wallet.

## Reviewer notes

### Mechanism

settle (lines 107-130) is gated by onlyOrderMatchingEngine (273-284): the caller must be address(0), which only an eth_call simulation can be, or an address in orderMatchingEngine, set for the deployer in the constructor (line 74) and by the owner's updateOrderMatchingEngine (368-373). It checks expiry and an unused order hash, then requires _confirmSignature (314-330): the EIP-712 order hash is recovered with OpenZeppelin ECDSA.recover, and the recovered address must equal order.maker or be a swapper the maker approved in authorizedSwappers. _executeOrder then pulls amountIn of tokenIn from the maker to the taker with transferFrom (line 190), calls the taker back, sends the output to the maker and marks the order executed. So makers keep their tokens in their own wallets and trade only by an ECDSA signature. Under EIP-8151 a maker whose account has real code recovers to nothing, so its own signature places no order; an EIP-7702 delegation still recovers. setApprovalForAll (354-359) is a direct call keyed on msg.sender, so such a maker can still approve another key, whose signatures pass line 325. The order matching engine sends the call and earns nothing (settle moves the maker's tokens to the taker and pays the engine nothing (checks gate-src, gate-probe, transfer-line)); under the owner's sender ruling it is a set party that loses nothing if the check fails, so no-vouch stays. The owner at the block is an account without code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path or a code-size branch for a maker with code: neither isValidSignature selector is in the runtime code, and _confirmSignature has only the two ECDSA comparisons (lines 314-330).
- Ruled out: A direct way to place an order: no function moves a maker's tokens except settle, and settle needs the signature (line 127); the simulation overload (lines 133-153) requires msg.sender to be address(0), which no transaction can be.
- Ruled out: A closed path: the contract has no pause; the owner, an account without code, can enable engines, and the constructor enabled the deployer.
- Ruled out: Maker funds that the change could lock: a settled order pulls the maker's tokens straight from the maker's own wallet (line 190), so makers keep no deposit here.

### Questions

- Whose is the ETH it holds: takers' prepaid gas (withdrawGas, lines 407-425) or payments during settle (lines 237-256)? The GasDeposit and GasWithdraw logs answer it.
- Which order matching engines are enabled at the block? The constructor enabled the deployer; only the OrderMatchingEngine logs show the set. With none the path is dormant, and the live owner can enable one.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender is a set party that earns nothing; stays no-vouch.
