---
id: gastankmodule-d156a097-signed-shortcut-lost
format: 2
title: Gas tank relays refuse fee signers whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; Gelato's side earns the fee, so it calls the wallet first."
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd156a09704171afe371572d4aece2f75112b9677'
  name: GasTankModule
  code: verified
  code_url: https://etherscan.io/address/0xd156a09704171afe371572d4aece2f75112b9677#code
  copies: 1
  upgradeable: 'no'
  admin: '0xab691da4bea19dd7041ec0fecee4b2775e5b9706'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell owners and delegates to send Safe transactions themselves once their accounts take real code; a 7702
  delegation still works.
evidence_level: source
checks:
- id: sender
  source: '0xd156a09704171afe371572d4aece2f75112b9677'
  file: src/GasTankModule.sol
  line: 362
  has: address sender = _getMsgSender();
  says: the signer must be the user appended by Gelato's relay
  for:
  - evidence-1
  - what
- id: recover
  source: '0xd156a09704171afe371572d4aece2f75112b9677'
  file: src/GasTankModule.sol
  line: 370
  has: ECDSA.tryRecover(keccak256(transferHashData), _feeSignature);
  says: the fee signature is recovered with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xd156a09704171afe371572d4aece2f75112b9677'
  file: src/GasTankModule.sol
  line: 372
  has: sender != signer) revert GasTankModule__payFees_invalidSigner();
  says: the call reverts unless the recovered address is the relayed sender
  for:
  - evidence-1
  - justification
  - what
- id: owner-or-delegate
  source: '0xd156a09704171afe371572d4aece2f75112b9677'
  file: src/GasTankModule.sol
  lines:
  - 424
  - 431
  has: Safe(payable(_gasTank)).isOwner(_signer)
  says: the signer must be an owner of the gas tank Safe or a delegate allowed for the fee token
  for:
  - what
- id: pull
  source: '0xd156a09704171afe371572d4aece2f75112b9677'
  file: src/GasTankModule.sol
  line: 387
  has: _pullFee(Safe(payable(_gasTank)), feeToken, totalFee);
  says: the fee is taken from the users' gas tank Safe
  for:
  - what
  - whose
  - justification

- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd156a09704171afe371572d4aece2f75112b9677'
  is: '0'
  says: the module itself holds no ETH
  for:
  - whose
- id: relay-only
  source: '0xd156a09704171afe371572d4aece2f75112b9677'
  file: src/GasTankModule.sol
  line: 189
  has: onlyGelatoRelayERC2771
  says: execTransaction accepts only Gelato's ERC-2771 relay contracts as sender
  for:
  - evidence-2
  - what
  - justification

- id: relay-addrs
  source: '0xd156a09704171afe371572d4aece2f75112b9677'
  file: lib/relay-context-contracts/contracts/base/GelatoRelayERC2771Base.sol
  lines:
  - 27
  - 28
  has: _forwarder == GELATO_RELAY_CONCURRENT_ERC2771
  says: on mainnet the allowed senders are the two Gelato relay contracts
  for:
  - evidence-2
  - what
- id: gelato-only
  call: '0xb539068872230f20456cf38ec52ef2f91af4ae49'
  data: '0xb9d16f1c00000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee0000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d156a09704171afe371572d4aece2f75112b967700000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002540be3ff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: Only callable by gelato
  says: GelatoRelayERC2771's relay call refuses a sender other than Gelato's contract
  for:
  - evidence-2
  - what
- id: gelato-only-concurrent
  call: '0x8598806401a63ddf52473f1b3c55bc9e33e2d73b'
  data: '0xd39bd01600000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee0000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d156a09704171afe371572d4aece2f75112b967700000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000002540be3ff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: Only callable by gelato
  says: GelatoRelayConcurrentERC2771's relay call refuses a sender other than Gelato's contract
  for:
  - what
- id: gelato-addr
  call: '0xb539068872230f20456cf38ec52ef2f91af4ae49'
  fn: gelato()(address)
  args: []
  is: '0x3caca7b48d0573d793d3b0279b5f0029180e83b6'
  says: Gelato's own contract is the relay's only allowed caller
  for:
  - evidence-2
- id: safe-direct
  source: '0xd156a09704171afe371572d4aece2f75112b9677'
  file: lib/safe-contracts/contracts/Safe.sol
  line: 321
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: a Safe owner that sends the Safe transaction itself counts without an ECDSA signature
  for:
  - action
  - justification
  - what
- id: two-relays
  source: '0xd156a09704171afe371572d4aece2f75112b9677'
  file: lib/relay-context-contracts/contracts/constants/GelatoRelay.sol
  line: 6
  has: GELATO_RELAY_CONCURRENT_ERC2771 = 0x8598806401A63Ddf52473F1B3C55bC9E33e2d73b
  says: a second relay is also an allowed caller
  for:
  - evidence-2
- id: gelato-concurrent
  call: '0x8598806401a63ddf52473f1b3c55bc9e33e2d73b'
  fn: gelato()(address)
  args: []
  is: '0x3caca7b48d0573d793d3b0279b5f0029180e83b6'
  says: the second relay also answers only to Gelato's contract
  for:
  - evidence-2
- id: gelato-fee
  source: '0xd156a09704171afe371572d4aece2f75112b9677'
  file: lib/relay-context-contracts/contracts/GelatoRelayContextERC2771.sol
  line: 77
  has: _getFeeToken().transfer(_getFeeCollector(), _getFee());
  says: the relay fee goes to Gelato's fee collector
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
- who: r-d156a097, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: the module allows two Gelato relays (GelatoRelayERC2771 and GelatoRelayConcurrentERC2771),
    not one; the bullet should say ''Gelato''s two ERC-2771 relays, the only allowed callers, revert any call not
    sent by Gelato''s own contract'' (the card was edited after this answer)'
- who: reader-188, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: GasTankModule (Safe module): Gelato relays execTransaction for a Safe owner or delegate who signs
    the gas-tank fee with ECDSA only (lines 362-372); the signed action registers nothing, and owners can still
    send Safe transactions themselves, so the author moved it from PQ-21 to PQ-19 signed-shortcut-lost, INFORMATIONAL,
    unfixed: no-vouch under the lead''s interim rule (15:00 UTC on #209): the signer loses and Gelato''s relay sends
    the checking call. Correction by the reader on the refuter''s objection: evidence-2 now names Gelato''s two
    ERC-2771 relays (both allowed callers, both answering only to Gelato''s contract), with the refuter''s two-relays
    and gelato-concurrent checks added. Refuter otherwise agreed.'
- who: "reader-188"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. GasTankModule (Safe module): Gelato relays execTransaction for a Safe owner or delegate who signs the gas-tank fee with ECDSA only (lines 362-372); the signed action registers nothing, and owners can still send Safe transactions themselves, so the author moved it from PQ-21 to PQ-19 signed-shortcut-lost, INFORMATIONAL, unfixed: no-vouch under the lead's interim rule (15:00 UTC on #209): the signer loses and Gelato's relay sends the checking call. Correction by the reader on the refuter's objection: evidence-2 now names Gelato's two ERC-2771 relays (both allowed callers, both answering only to Gelato's contract), with the refuter's two-relays and gelato-concurrent checks added. Refuter otherwise agreed."
  claims: "0e54c779e9f01d6fd08c91c160d9ce09949bf7c154184aef2f9df5a450fc6ad6"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "fixed: Gelato's relay sends the call and earns the relay fee paid to its fee collector, so it can call the signer's wallet first and the wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; Gelato's side earns the fee, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "d116854d3266514c499df245a6a0af8e7832ee5892457a0715c9c602f670f8e4"

related: []
---

## What happens

Owners and delegates of a gas tank Safe pay Gelato relay fees from it by signing the fee with ECDSA. Signers whose accounts take real code are refused; EIP-7702 delegations still work. Gelato's relay earns the fee and can call the signer's wallet first.

## Evidence

- [_payFees](https://sourcify.dev/#/lookup/0xd156a09704171afe371572d4aece2f75112b9677) recovers the fee signature with ECDSA and reverts unless it equals the relayed sender (lines 362-372).
- [Gelato's two ERC-2771 relays](https://etherscan.io/address/0xb539068872230f20456cf38ec52ef2f91af4ae49), the only allowed callers, both answer only to Gelato's own contract.

## Reviewer notes

### Mechanism

execTransaction (GasTankModule.sol, lines 181-199) is onlyGelatoRelayERC2771: msg.sender must be GelatoRelayERC2771 (0xb539...ae49) or GelatoRelayConcurrentERC2771 (0x8598...d73b), and both revert 'Only callable by gelato' for a caller other than Gelato's contract 0x3cac...83b6. _payFees (lines 351-391) takes the user from the ERC-2771 suffix (_getMsgSender), recovers the EIP-712 AllowedFee signature with ECDSA.tryRecover, reverts unless the recovered address equals that user, requires it to be an owner of the gas tank Safe or a delegate allowed for the fee token, then pulls the fee from the gas tank with execTransactionFromModule and pays Gelato. Under EIP-8151 a user whose account has real code recovers nothing, so the call reverts with payFees_invalidSigner. Gelato's relay sends the call and its side earns the relay fee paid to Gelato's fee collector (the module pulls the fee from the Safe and transfers it to Gelato's fee collector (check gelato-fee)); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151. The Safe transaction itself stays open: Safe 1.4.1 checkNSignatures counts an owner that sends the transaction (line 321), so the owner pays gas itself instead. Owner() is an account with nonce 9,933 and no code; it can only set the admin fee and withdraw fees this module holds (0 ETH, fee percentage 0 at the block).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: _payFees uses ECDSA.tryRecover only and compares with the sender (lines 370-372).
- Ruled out: a direct call to execTransaction: onlyGelatoRelayERC2771 refuses a sender other than Gelato's two relay contracts (line 189, base lines 27-28).
- Ruled out: a rated issue: no gas amount is fixed for the recovery and no signature is kept and checked later; the signature is checked in the same call that uses it.
- Ruled out: entry or registration (the row's earlier root issue): the signature authorises one relayed call and its fee, not joining; the act stays open through the Safe directly, so it is a signed shortcut.
- Ruled out: Gelato's relay contracts also check the user's ECDSA signature on their own path; that is their own contract's issue, not this card's.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
