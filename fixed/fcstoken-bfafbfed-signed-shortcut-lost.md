---
id: fcstoken-bfafbfed-signed-shortcut-lost
format: 2
title: Signed FC2 token transfers stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses only the signed shortcut; the direct calls still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbfafbfed999933ca9f0a15f4c8519c3e564cdb03'
  name: FcsToken
  code: verified
  code_url: https://etherscan.io/address/0xbfafbfed999933ca9f0a15f4c8519c3e564cdb03#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use the direct transfer and approve calls, not signed ones, once your account takes real code.
evidence_level: source
checks:
- id: use
  source: '0xbfafbfed999933ca9f0a15f4c8519c3e564cdb03'
  file: FcsToken.sol
  line: 60
  has: address from = recover(hashedTx, _signature);
  says: the signed transfer takes its sender from recover
  for:
  - evidence-1
  - what
- id: fee
  source: '0xbfafbfed999933ca9f0a15f4c8519c3e564cdb03'
  file: FcsToken.sol
  line: 64
  has: balances[msg.sender] = balances[msg.sender].add(_fee);
  says: the relayer is paid its fee in the same call
  for:
  - what
- id: useapp
  source: '0xbfafbfed999933ca9f0a15f4c8519c3e564cdb03'
  file: FcsToken.sol
  line: 107
  has: address from = recover(hashedTx, _signature);
  says: the signed approval takes its owner from recover
  for:
  - what
- id: recov
  source: '0xbfafbfed999933ca9f0a15f4c8519c3e564cdb03'
  file: FcsToken.sol
  line: 388
  has: return ecrecover(hash, v, r, s);
  says: recover returns the ecrecover result
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0xbfafbfed999933ca9f0a15f4c8519c3e564cdb03'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - justification
  - what
- id: no1271b
  selector: '0xbfafbfed999933ca9f0a15f4c8519c3e564cdb03'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: nomint
  selector: '0xbfafbfed999933ca9f0a15f4c8519c3e564cdb03'
  fn: mint(address,uint256)
  absent: true
  says: no mint function in the runtime code
  for:
  - notes
- id: noowner
  selector: '0xbfafbfed999933ca9f0a15f4c8519c3e564cdb03'
  fn: owner()
  absent: true
  says: no owner function in the runtime code
  for:
  - notes
- id: supply
  call: '0xbfafbfed999933ca9f0a15f4c8519c3e564cdb03'
  fn: totalSupply()(uint256)
  args: []
  is: 50000000000
  says: total supply is 500 million tokens at 2 decimals
  for:
  - what
- id: live
  call: '0xbfafbfed999933ca9f0a15f4c8519c3e564cdb03'
  fn: transferPreSigned(bytes,address,uint256,uint256,uint256)(bool)
  args:
  - '0x47ce53fcff163587c2038307717305f6e4cb94f5433b45dd44c2d7085b4b28783f47b9557326bab6f06319839f1592a37373aa644fe09012a6cab8c715e8a70f1b'
  - '0x00000000000000000000000000000000000000aa'
  - 1000
  - 0
  - 1
  override:
    '0xbfafbfed999933ca9f0a15f4c8519c3e564cdb03':
      stateDiff:
        '0x3e51255cb1bb00175ac5829aeae2de3038ee9661d1f2e130f759cb14952986b4': '0x0000000000000000000000000000000000000000000000000000000000001388'
  is: true
  says: a signed transfer from a throwaway key holding a balance is accepted
  for:
  - what
- id: direct
  call: '0xbfafbfed999933ca9f0a15f4c8519c3e564cdb03'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 1
  from: '0xbeddc074473efce7e478aa6a693f566d78a9900f'
  is: true
  says: a holder's own direct transfer succeeds
  for:
  - action
  - justification
  - what
- id: srcdirect
  source: '0xbfafbfed999933ca9f0a15f4c8519c3e564cdb03'
  file: BasicToken.sol
  line: 32
  has: function transfer(address _to, uint256 _value) public returns (bool) {
  says: the direct transfer function
  for:
  - action
  - justification
- id: srcapprove
  source: '0xbfafbfed999933ca9f0a15f4c8519c3e564cdb03'
  file: StandardToken.sol
  line: 54
  has: function approve(address _spender, uint256 _value) public returns (bool) {
  says: the direct approve function
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-bfafbfed, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-122, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FcsToken: five ERC865 pre-signed functions, ECDSA only, each with a direct twin, fee paid in
    the same call; in use (500M supply, live deployer holds ~499.98M); runtime selectors and storage match the recovered
    source: INFORMATIONAL notice, refuter agrees'
- who: "reader-122"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: transferPreSigned takes its signer from ecrecover alone (FcsToken.sol:60,388) with no ERC-1271. The signed path is live (live), and direct transfer, approve, increaseApproval, decreaseApproval and transferFrom succeed."
  claims: "ef72bd4f65dc5e74b554dcfaef6cd4144b50c1cf860a12c2474082a49a8d776f"
related: []
---

## What happens

Holders can move tokens or set allowances by giving a relayer an ECDSA signature and a fee. The signer comes from ecrecover alone, with no ERC-1271 call: a holder whose account takes real code loses this path (an EIP-7702 delegation keeps working). Supply is 500 million tokens; direct calls work.

## Evidence

- [transferPreSigned](https://etherscan.io/address/0xbfafbfed999933ca9f0a15f4c8519c3e564cdb03#code) takes the sender from a recover function that returns the ecrecover result.

## Reviewer notes

### Mechanism

transferPreSigned, approvePreSigned, increaseApprovalPreSigned and decreaseApprovalPreSigned (FcsToken.sol, lines 43-186) recover the holder from a signature with recover (lines 366-390), which returns the ecrecover result; transferFromPreSigned (lines 196-221) recovers the spender the same way. Each pays msg.sender a fee in the same call and marks the signature bytes as used. No function asks a signer with code through ERC-1271. Each has a direct twin taken from msg.sender: transfer, approve, increaseApproval, decreaseApproval and transferFrom. There is no owner, no mint and no admin: the contract inherits ERC865, StandardToken and Console only.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the runtime code (no1271, no1271b).
- Ruled out: a later reliance by the relayer: the fee is paid in the same call that checks the signature, so nobody holds a signature that is checked later.
- Ruled out: a closed path: supply is 500 million tokens, the deployer's account still holds 499,979,700.08 of them and its direct transfer succeeds (supply, direct); a throwaway key with a balance has its signed transfer accepted (live).
- Ruled out: the supply figure in the source's declaration (1,000,000,000,000,000 units) differs from the supply read on chain (50,000,000,000 units); the card states only the chain's figure. The runtime holds the selectors of every signed and direct function named here.
- Ruled out: minting or an owner: no mint or owner selector in the runtime code (nomint, noowner).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
