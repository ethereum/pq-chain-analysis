---
id: contract-090bd187-signed-shortcut-lost
format: 2
title: EQTEST holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x090bd18754e76305b6c1847e8bdc62470706614f'
  code: bytecode
  code_url: https://etherscan.io/address/0x090bd18754e76305b6c1847e8bdc62470706614f#code
  copies: 2
  family: db02808296da0f983db1f5c3b2ea95d1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: permit-fn
  selector: '0x090bd18754e76305b6c1847e8bdc62470706614f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x090bd18754e76305b6c1847e8bdc62470706614f'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
  - what
- id: permit-ok
  call: '0x090bd18754e76305b6c1847e8bdc62470706614f'
  data: '0xd505accf000000000000000000000000267228fc1e0cdd70e5907fdd47451f0bdaa6186c000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001babc21474fe81cd8c6de8f729d368aca5f4a76af808f3f2ee383cd303686cd99702ccfde99bdc8f0096e2a8059311aa4767e501ea6504521fb939d2b428f2a088'
  is: 0x
  says: a permit signed with ECDSA by the holder 0x267228fc… (a fresh key) for spender 0xdead is accepted
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-wrong
  call: '0x090bd18754e76305b6c1847e8bdc62470706614f'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001babc21474fe81cd8c6de8f729d368aca5f4a76af808f3f2ee383cd303686cd99702ccfde99bdc8f0096e2a8059311aa4767e501ea6504521fb939d2b428f2a088'
  reverts_with: '0x4b800e46'
  says: 'the same signature for another owner reverts with ERC2612InvalidSigner: the recovered address must be the
    holder'
  for:
  - evidence-1
  - justification
  - what
- id: permit-code
  call: '0x090bd18754e76305b6c1847e8bdc62470706614f'
  data: '0xd505accf000000000000000000000000267228fc1e0cdd70e5907fdd47451f0bdaa6186c000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001babc21474fe81cd8c6de8f729d368aca5f4a76af808f3f2ee383cd303686cd99702ccfde99bdc8f0096e2a8059311aa4767e501ea6504521fb939d2b428f2a088'
  override:
    '0x267228fc1e0cdd70e5907fdd47451f0bdaa6186c':
      code: '0x00'
  is: 0x
  says: 'with the holder given code, permit is still decided by ECDSA alone: the code never asks the holder''s account'
  for:
  - action
  - what
- id: approve-ok
  call: '0x090bd18754e76305b6c1847e8bdc62470706614f'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  from: '0x267228fc1e0cdd70e5907fdd47451f0bdaa6186c'
  is: true
  says: a holder's direct approve call succeeds without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x090bd18754e76305b6c1847e8bdc62470706614f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x090bd18754e76305b6c1847e8bdc62470706614f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x090bd18754e76305b6c1847e8bdc62470706614f'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0x090bd18754e76305b6c1847e8bdc62470706614f'
  fn: symbol()(string)
  is: EQTEST
  says: the token's symbol is EQTEST
  for:
  - what
- id: name
  call: '0x090bd18754e76305b6c1847e8bdc62470706614f'
  fn: name()(string)
  is: Equo Test
  says: the token's name is Equo Test
  for:
  - notes
- id: metadata
  call: '0x090bd18754e76305b6c1847e8bdc62470706614f'
  fn: metadataURI()(string)
  is: '{"description":"Equo mainnet test coin. Not an investment.","image":"https://equo-fun.vercel.app/img/apple-touch-icon.png","website":"https://equo-fun.vercel.app"}'
  says: the token's own metadata calls it a test coin
  for:
  - what
- id: owner
  call: '0x090bd18754e76305b6c1847e8bdc62470706614f'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no owner is set at the block
  for:
  - notes
- id: recover-gas
  bytecode: '0x090bd18754e76305b6c1847e8bdc62470706614f'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-090bd187, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Equo Test (EQTEST), unverified (bytecode and live calls): permit accepts the holder''s ECDSA signature
    and reverts ERC2612InvalidSigner for another recovered address, no ERC-1271 selector; approve is the direct
    twin. A holder whose account takes real code loses only permit: PQ-19, INFORMATIONAL. owner() is zero, so nobody
    reconfigures it; its metadata calls it a test coin. Refuter agreed on every part. Candidate: bytecode evidence.
    No corrections.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: calls at the block: a fresh holder's permit passes, the same signature for another owner reverts, and with code at the holder ECDSA still decides; approve works directly; no ERC-1271 selector in any form"
  claims: "891e3d1f0674b4ed2b476b85a007e229611cdbdb7cb4a560c90a404a0682a7f9"
related: []
---

## What happens

Equo Test (EQTEST), a token its metadata calls a test coin, lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x090bd18754e76305b6c1847e8bdc62470706614f#code) accepts the holder's ECDSA signature and reverts when the recovered address is another; the code holds no ERC-1271 selector.
- [approve](https://etherscan.io/address/0x090bd18754e76305b6c1847e8bdc62470706614f#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The code is unverified. It is an OpenZeppelin-style ERC20Permit inside a LayerZero OFT (selectors for permit, approve, lzReceive, send, quoteSend). permit recovers the signer of the EIP-712 Permit digest with ecrecover, called with all remaining gas, and reverts with ERC2612InvalidSigner(recovered, owner) unless the two match, then sets the allowance. A permit signed by a fresh key at the pinned block is accepted by eth_call; the same signature with another owner reverts with 0x4b800e46 naming the recovered address. With the holder given code by a state override, the same permit is still accepted: the code never tests or asks the holder's account, and neither ERC-1271 selector is in the bytecode. Under EIP-8151 the recovery returns no address for an account with real code, so its permits revert; a delegated account still recovers. approve sets the caller's own allowance with no signature. owner() is the zero address, so no one can reconfigure the OFT.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the bytecode, and a permit for a holder given code by a state override is still decided by ECDSA alone.
- Ruled out: another signed function: the study's scan counts one recovery in this code; lzReceive credits tokens on the LayerZero endpoint's message, not on a signature.
- Ruled out: an unused copy: totalSupply() at this address is 1e27 base units and the dossier records 5 transactions calling it in the 90 days to the block. The other copy of this code is not named in the dossier and was not read.
- Ruled out: a rated issue beside the notice: the only call to the recovery precompile (PUSH1 0x01, GAS, STATICCALL at offset 0x3072) forwards all remaining gas, and no replay is listed for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
