---
id: umbra-fb2dc580-sender-gas-limits
format: 2
title: 'Umbra: relayed stealth withdrawals with tight gas limits fail under EIP-8151'
status: candidate
severity: LOW
justification: 'A sender''s gas limit: the code fixes no gas amount for the recovery, so a new estimate after activation
  fixes it.'
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfb2dc580eed955b528407b4d36ffafe3da685401'
  name: Umbra
  project: scopelift
  code: verified
  code_url: https://etherscan.io/address/0xfb2dc580eed955b528407b4d36ffafe3da685401#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5777aa6f437399af6cef2fce0be8d4b4ed7c7232'
value:
  usd: 5522
  whose: users
  basis: held
activity:
  txs_90d: 364
impact: liveness
action: Re-estimate relayed withdrawals' gas limits (relayer 0x5e1b…2a33) after EIP-8151 activates; no replay yet
  measures the extra gas.
evidence_level: executed
checks:
- id: onbehalf
  source: '0xfb2dc580eed955b528407b4d36ffafe3da685401'
  file: contracts/Umbra.sol
  line: 187
  has: function withdrawTokenOnBehalf(
  says: anyone can submit a withdrawal on behalf of a stealth address
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xfb2dc580eed955b528407b4d36ffafe3da685401'
  file: contracts/Umbra.sol
  line: 320
  has: address _recoveredAddress = ecrecover(_digest, _v, _r, _s);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: match
  source: '0xfb2dc580eed955b528407b4d36ffafe3da685401'
  file: contracts/Umbra.sol
  line: 321
  has: _recoveredAddress == _stealthAddr
  says: it must be the stealth address named in the call
  for:
  - evidence-1
  - what
- id: rec-gas
  bytecode: '0xfb2dc580eed955b528407b4d36ffafe3da685401'
  has: 600060018287878760405160008152602001604052604051808581526020018460ff1681526020018381526020018281526020019450505050506020604051602081039080840390855afa1580156114ed573d6000803e3d6000fd
  says: the recovery is a STATICCALL to address 1 given GAS; a failed call reverts
  for:
  - evidence-1
  - justification
  - what
- id: credit
  source: '0xfb2dc580eed955b528407b4d36ffafe3da685401'
  file: contracts/Umbra.sol
  line: 141
  has: tokenPayments[_receiver][_tokenAddr] = _amount;
  says: tokens held here are credited to their stealth receivers
  for:
  - whose
- id: direct
  source: '0xfb2dc580eed955b528407b4d36ffafe3da685401'
  file: contracts/Umbra.sol
  line: 155
  has: function withdrawToken(address _acceptor, address _tokenAddr) external {
  says: a stealth address can withdraw by its own call
  for:
  - notes
- id: tx-f565
  tx: '0xf565fbd7dd01a5707348d43c6e515124c182a394a47e57ca925af53766c7f0b6'
  to: '0xfb2dc580eed955b528407b4d36ffafe3da685401'
  ok: true
  says: a relayed withdrawal sent here succeeded
  for:
  - action
  - evidence-2
  - what
- id: tx-daed
  tx: '0xdaed227c5cb15b925d78a4f90616489390dba70ff872960d174cfe995c4e0e7e'
  to: '0xfb2dc580eed955b528407b4d36ffafe3da685401'
  ok: true
  says: a second relayed withdrawal sent here succeeded
  for:
  - action
  - evidence-3
  - what
- id: relayer-code
  code: '0x5e1b51279d7a1fa981f98612e2a7c9e6545e2a33'
  is: empty
  says: the relayer has no code
  for:
  - notes
- id: relayer-nonce
  nonce: '0x5e1b51279d7a1fa981f98612e2a7c9e6545e2a33'
  is: 151
  says: the relayer has nonce 151 at the block
  for:
  - notes
- id: r-today-f565
  replay: '0xf565fbd7dd01a5707348d43c6e515124c182a394a47e57ca925af53766c7f0b6'
  run: today
  ok: true
  says: replayed today the first withdrawal passes as sent
  for:
  - evidence-2
  - what
- id: r-8151-f565
  replay: '0xf565fbd7dd01a5707348d43c6e515124c182a394a47e57ca925af53766c7f0b6'
  run: eip8151
  ok: false
  says: under EIP-8151 it runs out of gas at its 75,691 limit
  for:
  - action
  - evidence-2
  - justification
  - what
- id: r-today-daed
  replay: '0xdaed227c5cb15b925d78a4f90616489390dba70ff872960d174cfe995c4e0e7e'
  run: today
  ok: true
  says: replayed today the second withdrawal passes as sent
  for:
  - evidence-3
  - what
- id: r-8151-daed
  replay: '0xdaed227c5cb15b925d78a4f90616489390dba70ff872960d174cfe995c4e0e7e'
  run: eip8151
  ok: false
  says: under EIP-8151 it runs out of gas at its 75,820 limit
  for:
  - action
  - evidence-3
  - what
- id: team
  source: '0xfb2dc580eed955b528407b4d36ffafe3da685401'
  file: 'contracts/Umbra.sol'
  line: 102
  has: 'https://github.com/ScopeLift/umbra-protocol/issues/54'
  says: 'the contract''s own comment points to ScopeLift''s umbra-protocol repository'
  for:
  - notes
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-fb2dc580, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: ''ecrecover, given all remaining gas'' is false; the STATICCALL gets at most all but
    1/64 of the gas left. Write ''when ecrecover, called with all but 1/64 of the gas left, returns the stealth
    address''.; evidence-1: ''the code gives that call all remaining gas'' is false for the same reason. Write ''the
    code passes that call all but 1/64 of the gas left (no fixed amount)''.; justification: ''the code gives the
    recovery all remaining gas'' is false. Write ''A sender''s gas limit: the code fixes no g (the card was edited
    after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Umbra: withdrawTokenOnBehalf pays a stealth payment when ecrecover (no fixed gas) returns the stealth
    address; relayer 0x5e1b...2a33''s withdrawals 0xf565...f0b6 and 0xdaed...0e7e had limits 406 and 407 above the
    least that passes (author''s and refuter''s bisects) and run out of gas in EIP-8151 replays. The stealth address
    can still withdraw directly. LOW PQ-18, liveness, users, candidate (no more-gas run). Refuter objected only
    to ''all remaining gas'' wording; the reader fixed it and resubmitted ACCEPTED.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Team scopelift: Umbra.sol line 102 of the verified source reads \"https://github.com/ScopeLift/umbra-protocol/issues/54\"; the card's other checks still hold on the node."
  claims: "b408fe01d544f867f66ea069055713e73fa4b625d6e65cc3c07d0f60933aede9"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: scopelift: Umbra.sol:102 reads \"https://github.com/ScopeLift/umbra-protocol/issues/54\"; 11 checks and the header facts hold on the node, 4 replays or refs not re-run here"
  claims: "164f4e6595ad3d3943b832e39d2267e7c7160eb3aa49dc502dcce53c8d57bed9"
related: []
---

## What happens

Umbra pays out a stealth payment on anyone's call when ecrecover, given all but 1/64 of the remaining gas, returns the stealth address. Under EIP-8151 two real withdrawals sent by relayer 0x5e1b…2a33 run out of gas at the limits it set.

## Evidence

- [withdrawTokenOnBehalf](https://etherscan.io/address/0xfb2dc580eed955b528407b4d36ffafe3da685401#code) pays out only if ecrecover returns the stealth address; the code gives that call all but 1/64 of the remaining gas.
- [A real relayed withdrawal](https://etherscan.io/tx/0xf565fbd7dd01a5707348d43c6e515124c182a394a47e57ca925af53766c7f0b6) passes as sent and runs out of gas replayed under EIP-8151.
- [A second one](https://etherscan.io/tx/0xdaed227c5cb15b925d78a4f90616489390dba70ff872960d174cfe995c4e0e7e) from the same relayer does the same.

## Reviewer notes

### Mechanism

withdrawTokenOnBehalf (selector 0x81ab0fcd, Umbra.sol lines 187-206) calls _validateWithdrawSignature, which hashes the chain id, this address, acceptor, token, sponsor, fee, hook and data, recovers with Solidity's ecrecover (line 320) and requires a non-zero result equal to the stealth address (line 321); the runtime makes it a STATICCALL to address 1 with GAS and reverts if the call fails. _withdrawTokenInternal then deletes the payment and transfers the token to the acceptor and the fee to the sponsor. All 22 TokenWithdrawal events in blocks 26,340,000-26,438,999 come from withdrawTokenOnBehalf calls sent by relayer 0x5e1b51279d7a1fa981f98612e2a7c9e6545e2a33 (no code, nonce 151 at the block), with limits 5,200-5,400 above gasUsed (gasUsed is after the refund for the deleted payment). Not re-runnable here: eth_call at block 26,376,390 from the relayer with the calldata of 0xf565...f0b6 passes at 75,285 and runs out of gas at 75,284, so its 75,691 limit is 406 above the least that passes, below the 3,100 a cold recovery adds. The dossier's replays of 0xf565...f0b6 (USDC) and 0xdaed...0e7e (USDT) pass today and run out of gas under EIP-8151 alone at 75,691 and 75,820; no more-gas run exists.

### Checks

- Team: line 102 of contracts/Umbra.sol in the verified source reads "https://github.com/ScopeLift/umbra-protocol/issues/54".
- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the recovery is a STATICCALL given GAS (all but 1/64 of what is left), so the fault is the sender's limit.
- Ruled out: a bundled step that checks the same signer: the other calls are the token transfers to the acceptor and the sponsor, which check no signature; no hook is called (hook is zero).
- Ruled out: a lasting stop: a stealth address can still withdraw by its own direct call, withdrawToken (line 155), with no signature, if it pays its own gas.
- Ruled out: the stealth addresses' own migration (their signature recovered against the address named in the call) is another issue's question, not folded here.
- Ruled out: breadth: the relayer's limits sit 5,200-5,400 above gasUsed on every withdrawal in the window, so relayed withdrawals estimated before activation fail, not just the two replayed.
- Ruled out: the old card's claim that the transaction passes with more gas: no more-gas run is in the dossier, so the card does not say it.

### Questions

- Replay 0xf565fbd7dd01a5707348d43c6e515124c182a394a47e57ca925af53766c7f0b6 and 0xdaed227c5cb15b925d78a4f90616489390dba70ff872960d174cfe995c4e0e7e with run eip8151_more_gas: the dossier has no more-gas run, so the gas these withdrawals need under EIP-8151 is not measured.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
