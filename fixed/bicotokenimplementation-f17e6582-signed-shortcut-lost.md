---
id: bicotokenimplementation-f17e6582-signed-shortcut-lost
format: 2
title: BICO holders whose accounts take real code lose signed approve and transfer
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf17e65822b568b3903685a7c9f496cf7656cc6c2'
  name: BicoTokenImplementation
  project: biconomy
  code: verified
  code_url: https://etherscan.io/address/0x95cc3a10636c5bdffe4045d7bf00efb787e1bbe1#code
  proxy_of: '0x95cc3a10636c5bdffe4045d7bf00efb787e1bbe1'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2a2d6e4919ff1519e3d7ede8e44164025654bce3'
value:
  usd: 8021
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that approveWithSig and transferWithSig stop once their account takes real code; direct approve
  and transfer keep working.
evidence_level: source
checks:
- id: impl
  storage: '0xf17e65822b568b3903685a7c9f496cf7656cc6c2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000095cc3a10636c5bdffe4045d7bf00efb787e1bbe1'
  says: the proxy runs BicoTokenImplementation 0x95cc3a10...bbe1
  for:
  - what
- id: name
  call: '0xf17e65822b568b3903685a7c9f496cf7656cc6c2'
  fn: name()(string)
  is: Biconomy Token
  says: the token's name on chain is Biconomy Token
  for:
  - what
- id: symbol
  call: '0xf17e65822b568b3903685a7c9f496cf7656cc6c2'
  fn: symbol()(string)
  is: BICO
  says: the token's symbol is BICO
  for:
  - notes
- id: supply
  call: '0xf17e65822b568b3903685a7c9f496cf7656cc6c2'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: '1,000,000,000 BICO are outstanding at the block: the token is in use'
  for:
  - what
  - whose
- id: own-balance
  call: '0xf17e65822b568b3903685a7c9f496cf7656cc6c2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf17e65822b568b3903685a7c9f496cf7656cc6c2'
  is: '31385571141245821704700'
  says: the token address itself holds 31,385.57 BICO
  for:
  - notes
- id: paused
  call: '0xf17e65822b568b3903685a7c9f496cf7656cc6c2'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused
  for:
  - notes
- id: forwarder
  call: '0xf17e65822b568b3903685a7c9f496cf7656cc6c2'
  fn: _trustedForwarder()(address)
  is: '0x84a0856b038eaad1cc7e297cf34a7e72685a8693'
  says: the trusted forwarder is 0x84a0856b...8693
  for:
  - notes
- id: approve-sel
  selector: '0x95cc3a10636c5bdffe4045d7bf00efb787e1bbe1'
  fn: approveWithSig(uint8,bytes32,bytes32,uint256,address,uint256,address,uint256)
  says: the code has approveWithSig
  for:
  - what
- id: transfer-sel
  selector: '0x95cc3a10636c5bdffe4045d7bf00efb787e1bbe1'
  fn: transferWithSig(uint8,bytes32,bytes32,uint256,address,uint256,address,uint256)
  says: the code has transferWithSig
  for:
  - what
- id: approve-recover
  source: '0x95cc3a10636c5bdffe4045d7bf00efb787e1bbe1'
  file: BicoTokenImplementation.sol
  line: 1274
  has: address recoveredAddress = ECDSA.recover(digest, abi.encodePacked(_r, _s, _v));
  says: approveWithSig recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-match
  source: '0x95cc3a10636c5bdffe4045d7bf00efb787e1bbe1'
  file: BicoTokenImplementation.sol
  line: 1276
  has: 'require(_owner == recoveredAddress, "BICO:: invalid approval:Unauthorized");'
  says: the recovered address must be the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-set
  source: '0x95cc3a10636c5bdffe4045d7bf00efb787e1bbe1'
  file: BicoTokenImplementation.sol
  line: 1279
  has: _approve(_owner, _spender, _value);
  says: a valid signature sets the holder's allowance
  for:
  - evidence-1
  - whose
- id: transfer-recover
  source: '0x95cc3a10636c5bdffe4045d7bf00efb787e1bbe1'
  file: BicoTokenImplementation.sol
  line: 1322
  has: address recoveredAddress = ECDSA.recover(digest, abi.encodePacked(_r, _s, _v));
  says: transferWithSig recovers the signer with ECDSA
  for:
  - evidence-2
  - what
- id: transfer-match
  source: '0x95cc3a10636c5bdffe4045d7bf00efb787e1bbe1'
  file: BicoTokenImplementation.sol
  line: 1324
  has: 'require(_sender == recoveredAddress, "BICO:: invalid transfer:Unauthorized");'
  says: the recovered address must be the sender named in the call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-act
  source: '0x95cc3a10636c5bdffe4045d7bf00efb787e1bbe1'
  file: BicoTokenImplementation.sol
  line: 1327
  has: _transfer(_sender, _recipient, _amount);
  says: a valid signature moves the named sender's tokens
  for:
  - evidence-2
  - whose
- id: ecdsa-zero
  source: '0x95cc3a10636c5bdffe4045d7bf00efb787e1bbe1'
  file: BicoTokenImplementation.sol
  lines:
  - 831
  - 832
  has: 'require(signer != address(0), "BICO:: ECDSA: invalid signature");'
  says: the library uses plain ecrecover and reverts on a zero result
  for:
  - what
- id: approve-direct
  source: '0x95cc3a10636c5bdffe4045d7bf00efb787e1bbe1'
  file: BicoTokenImplementation.sol
  lines:
  - 1050
  - 1051
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: transfer-direct
  source: '0x95cc3a10636c5bdffe4045d7bf00efb787e1bbe1'
  file: BicoTokenImplementation.sol
  lines:
  - 1031
  - 1032
  has: _transfer(_msgSender(), recipient, amount);
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no-1271
  bytecode: '0x95cc3a10636c5bdffe4045d7bf00efb787e1bbe1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x95cc3a10636c5bdffe4045d7bf00efb787e1bbe1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: full-gas
  bytecode: '0x95cc3a10636c5bdffe4045d7bf00efb787e1bbe1'
  has: 6020604051602081039080840390855afa15
  says: the precompile is called with no fixed gas amount (GAS, STATICCALL)
  for:
  - notes
- id: team
  source: '0x95cc3a10636c5bdffe4045d7bf00efb787e1bbe1'
  file: BicoTokenImplementation.sol
  line: 958
  has: _name = "Biconomy Token";
  says: 'the verified source names the team: _name = "Biconomy Token";'
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f17e6582, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (BICO token proxy of the removed BicoTokenImplementation). approveWithSig
    and transferWithSig require the plain-ecrecover signer to equal the holder named (no ERC-1271), beside direct
    approve and transfer; not paused; 1B BICO outstanding. The trusted forwarder has its own card. INFORMATIONAL
    PQ-19, liveness, users. Refuter agreed with no objection.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team biconomy rests on `team`: BicoTokenImplementation.sol lines 958-958: _name = \"Biconomy Token\";"
  claims: "8dec85a1456014b2b1d65fb7152e8d70f66c1ef2e0e4b8edef9efaabbcfd34f2"
related: []
---

## What happens

The Biconomy Token lets holders of its 1,000,000,000 BICO approve a spender or transfer by ECDSA signature (approveWithSig, transferWithSig) or by direct approve and transfer calls. A holder whose account takes real code can no longer use the signed ways; an EIP-7702 delegation keeps working.

## Evidence

- [approveWithSig](https://etherscan.io/address/0x95cc3a10636c5bdffe4045d7bf00efb787e1bbe1#code) recovers the signer with ECDSA and requires it to equal the holder named; the code never asks the holder's account.
- [transferWithSig](https://etherscan.io/address/0x95cc3a10636c5bdffe4045d7bf00efb787e1bbe1#code) recovers the signer the same way, requires it to equal the sender named and moves that sender's tokens.
- [approve and transfer](https://etherscan.io/address/0x95cc3a10636c5bdffe4045d7bf00efb787e1bbe1#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of BicoTokenImplementation 0x95cc3a10636c5bdffe4045d7bf00efb787e1bbe1, named Biconomy Token, symbol BICO. approveWithSig (lines 1246-1280) builds the EIP-712 digest with the owner's per-batch nonce, recovers the signer with the bundled ECDSA library (line 1274; plain ecrecover at line 831, which reverts on a zero result at line 832), requires it to equal _owner (line 1276) and sets that owner's allowance (line 1279). transferWithSig (lines 1293-1328) does the same for _sender (lines 1322-1324) and transfers that sender's tokens (line 1327). approve (lines 1050-1053) and transfer (lines 1031-1034) act for _msgSender() with no signature, so a holder with real code keeps both acts by a direct call. Under EIP-8151 the recovery returns nothing for an account with real code, so both signed functions revert for it; an EIP-7702 delegation still recovers. Both signed and direct functions carry whenNotPaused; the token is not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector (0x1626ba7e, 0x20c13b0b) is in the implementation's runtime code.
- Ruled out: a fixed gas amount on the recovery: the implementation's bytecode calls the precompile through Solidity's plain ecrecover sequence (DUP, GAS, STATICCALL), which forwards no fixed gas amount.
- Ruled out: another signed path: the source recovers only in approveWithSig (line 1274) and transferWithSig (line 1322). Calls through the trusted forwarder 0x84a0856b038eaad1cc7e297cf34a7e72685a8693 are checked by that contract, which has its own card (biconomyforwarder-84a0856b-signed-shortcut-lost); this token only reads the sender it appends.
- Ruled out: signature checked again later: both signed functions act in the same call; nobody relies on the signature afterwards.
- Ruled out: path closed: paused() is false; a pause would stop the direct functions too.
- Ruled out: the held value as the exposure: the tool's figure is what the token address itself holds (31,385.57 BICO among it); the holders' own balances make up the 1,000,000,000 BICO supply, and nothing of theirs is locked since approve and transfer stay open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
