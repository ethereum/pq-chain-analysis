---
id: tokenprofit-10462091-signed-shortcut-lost
format: 2
title: WISEr holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder whose account moves to real code loses the signed permit; the direct approve call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x10462091cb40f33eeb18541723b0ae4474c0c8ae'
  name: TokenProfit
  code: verified
  code_url: https://etherscan.io/address/0x10462091cb40f33eeb18541723b0ae4474c0c8ae#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call approve directly, not sign a permit, once their accounts take real code.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x10462091cb40f33eeb18541723b0ae4474c0c8ae'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x10462091cb40f33eeb18541723b0ae4474c0c8ae'
  has: 20c13b0b
  absent: true
  says: the code has no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x10462091cb40f33eeb18541723b0ae4474c0c8ae'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x10462091cb40f33eeb18541723b0ae4474c0c8ae'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  source: '0x10462091cb40f33eeb18541723b0ae4474c0c8ae'
  file: TokenBase.sol
  line: 274
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x10462091cb40f33eeb18541723b0ae4474c0c8ae'
  file: TokenBase.sol
  lines:
  - 281
  - 285
  has: recoveredAddress != ZERO_ADDRESS && recoveredAddress == _owner,
  says: the recovered address must be non-zero and equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x10462091cb40f33eeb18541723b0ae4474c0c8ae'
  file: TokenBase.sol
  lines:
  - 287
  - 291
  has: _approve( _owner, _spender, _value );
  says: a valid permit sets the holder's allowance
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x10462091cb40f33eeb18541723b0ae4474c0c8ae'
  file: TokenBase.sol
  lines:
  - 158
  - 163
  has: _approve( msg.sender, _spender, _value );
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-ok
  call: '0x10462091cb40f33eeb18541723b0ae4474c0c8ae'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x2ce24F88AB0BF5803469A2b0c4932884c310F35e'
  - '0x00000000000000000000000000000000000000a1'
  - '1000'
  - '99999999999'
  - '27'
  - '0xa239cb7096c4705b982e9691a35e95a477b8b8d8d0f0ddfcbb11526ad08946bc'
  - '0x3600fe84a8746fb97ab6865f66c363ee58eabdcfc3e6fa580c64e22331b7bc44'
  from: '0x000000000000000000000000000000000000dEaD'
  is: ''
  says: a permit signed by an owner without code succeeds at the block
  for:
  - notes
- id: approve-call
  call: '0x10462091cb40f33eeb18541723b0ae4474c0c8ae'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000a1'
  - '1'
  from: '0x000000000000000000000000000000000000dEaD'
  is: true
  says: a plain account can call approve directly at the block
  for:
  - action
  - evidence-2
  - justification
- id: supply
  call: '0x10462091cb40f33eeb18541723b0ae4474c0c8ae'
  fn: totalSupply()(uint256)
  is: 0
  says: the token has zero total supply at the block
  for:
  - what
- id: mint-off
  storage: '0x10462091cb40f33eeb18541723b0ae4474c0c8ae'
  slot: '7'
  is: 0
  says: the extraMintAllowed flag is false at the block
  for:
  - what
- id: buy-reverts
  call: '0x10462091cb40f33eeb18541723b0ae4474c0c8ae'
  fn: buySupply(uint256)(uint256)
  args:
  - '1'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'TokenProfit: MINT_NOT_ALLOWED'
  says: buySupply reverts because extra minting is off
  for:
  - what
- id: only-gov
  source: '0x10462091cb40f33eeb18541723b0ae4474c0c8ae'
  file: TokenProfit.sol
  lines:
  - 34
  - 40
  has: msg.sender == governanceContract
  says: only governanceContract can call setAllowMint
  for:
  - what
- id: set-allow
  source: '0x10462091cb40f33eeb18541723b0ae4474c0c8ae'
  file: TokenProfit.sol
  line: 441
  has: extraMintAllowed = _allow;
  says: governance can switch extra minting on and off
  for:
  - what
- id: governance
  call: '0x10462091cb40f33eeb18541723b0ae4474c0c8ae'
  fn: governanceContract()(address)
  is: '0x641ad78baca220c5bd28b51ce8e0f495e85fe689'
  says: the governance address is 0x641a...e689
  for:
  - what
- id: gov-code
  code: '0x641ad78baca220c5bd28b51ce8e0f495e85fe689'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: governance is an EOA carrying an EIP-7702 delegation
  for:
  - what
- id: gov-nonce
  nonce: '0x641ad78baca220c5bd28b51ce8e0f495e85fe689'
  min: 1
  says: the governance account has sent transactions and is live
  for:
  - what
- id: no-proxy
  storage: '0x10462091cb40f33eeb18541723b0ae4474c0c8ae'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so this is not a proxy
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-10462091, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 card: WISEr token permit recovers with ECDSA and compares to _owner with
    no ERC-1271 path; direct approve stays open; token dormant at block (totalSupply 0, extraMintAllowed false)
    with live 7702-delegated governance able to call setAllowMint'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the verified source and the node: permit recovers with ECDSA and compares to _owner with no ERC-1271 path, direct approve sets the caller allowance, and the token is dormant at the block with live governance. All 19 checks pass."
  claims: "070c04cfb1b20cb80f52369ba5985af1a741b785de122c6b9996d538bcac0214"
related: []
---

## What happens

The WISEr token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. The token is dormant: it has no supply and extra minting is off; governance can re-enable minting.

## Evidence

- [permit](https://etherscan.io/address/0x10462091cb40f33eeb18541723b0ae4474c0c8ae#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x10462091cb40f33eeb18541723b0ae4474c0c8ae#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

TokenBase.permit (lines 237-292) checks the deadline, builds the EIP-712 digest from DOMAIN_SEPARATOR, PERMIT_TYPEHASH, _owner, _spender, _value, nonces[_owner]++ and _deadline, rejects an s above the half order, and calls ecrecover at line 274. It requires the result to be non-zero and equal to _owner (lines 281-285), then sets _owner's allowance; there is no ERC-1271 call. approve (lines 152-166) sets msg.sender's own allowance directly. No other function in the verified source recovers a signature. Under EIP-8151 ecrecover returns nothing when _owner has real code, so permit reverts for that owner while a delegated owner still recovers. At the block totalSupply is 0 (slot 0), extraMintAllowed is false (slot 7), and governanceContract() is 0x641AD78BAca220C5BD28b51Ce8e0F495e85Fe689, a live EOA with an EIP-7702 delegation and nonce 7,542; onlyGovernance lets it call setAllowMint (lines 435-442) to re-enable buySupply.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, and permit compares the recovered address only with _owner (TokenBase.sol lines 281-285).
- Ruled out: another signed function left out of this card: the only ecrecover in the verified source is permit (TokenBase.sol line 274); Adapter.sol and the other files have none.
- Ruled out: a proxy or an implementation used only by proxies: the address runs TokenProfit itself, its EIP-1967 implementation slot is empty and the tool read no upgrade function, so the code is in use here.
- Ruled out: a path closed for good by dormancy: totalSupply is 0 and buySupply reverts TokenProfit: MINT_NOT_ALLOWED at the block, but governance 0x641AD78BAca220C5BD28b51Ce8e0F495e85Fe689 is a live EOA (nonce 7,542) that onlyGovernance lets call setAllowMint, so minting can reopen.
- Ruled out: a real transaction or replay under EIP-8151: the dossier has no scan, use or replay leads for this row, so none is cited; the finding rests on the verified source.
- Ruled out: a different signer or key: the recovered address is compared with the _owner argument of the call, not with a stored key; the card is about each holder's own signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
