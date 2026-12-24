---
id: freakypass-8d151038-fixed-signer
format: 2
title: FreakyPass sale signer is fixed and must not take real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8d15103820c2c4e06d4a2b38cf16b98e6854b94c'
  name: FreakyPass
  code: verified
  code_url: https://etherscan.io/address/0x8d15103820c2c4e06d4a2b38cf16b98e6854b94c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x31f0d2eda49929a7e42f9d12e129e3a2a96eddcf'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the sale signer's account free of real code while the sale runs, or mint passes by manager airdrop
  instead.
evidence_level: source
checks:
- id: ecdsa
  source: '0x8d15103820c2c4e06d4a2b38cf16b98e6854b94c'
  file: FreakyPass.sol
  line: 205
  has: return _signerAddress == ECDSA.recover(hash, signature);
  says: the signature is recovered with ECDSA and compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: salemint
  source: '0x8d15103820c2c4e06d4a2b38cf16b98e6854b94c'
  file: FreakyPass.sol
  line: 82
  has: if(!_isTrustedSigner(hash, signature)) revert InvalidSignature();
  says: saleMint reverts unless the signer check passes
  for:
  - what
- id: signer-decl
  source: '0x8d15103820c2c4e06d4a2b38cf16b98e6854b94c'
  file: FreakyPass.sol
  line: 59
  has: address private _signerAddress = 0x4018433648F2A6dB1014CBc3027AA950728607C2;
  says: the signer is a private variable set at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-slot
  storage: '0x8d15103820c2c4e06d4a2b38cf16b98e6854b94c'
  slot: '0x9'
  is: '0x0000000000000000000000004018433648f2a6db1014cbc3027aa950728607c2'
  says: the signer stored at the block is the deployment value
  for:
  - what
- id: signer-code
  code: '0x4018433648f2a6db1014cbc3027aa950728607c2'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: refuse
  call: '0x8d15103820c2c4e06d4a2b38cf16b98e6854b94c'
  data: '0xfd0525bc6dc4f3780d381c68f3ac7598d65ef81b52ad8f42aee04ff09ef9cea9e586a4af000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000070000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004173cddc6153026cabc2f8351107def8f51fb4783b86da463d9f00d12ba6b85ac37d6320a20e7ebffa16de99dc513e26c82c9db22913d6b1ce9cc7b92794f2effd1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x8baa579f'
  says: with the correct hash, a signature from another key is refused with InvalidSignature
  for:
  - what
- id: stage
  call: '0x8d15103820c2c4e06d4a2b38cf16b98e6854b94c'
  fn: getCurrentSaleStage()(uint8)
  is: 2
  says: the sale is in its whitelist stage
  for:
  - evidence-2
  - what
- id: price
  call: '0x8d15103820c2c4e06d4a2b38cf16b98e6854b94c'
  fn: getCurrentStagePrice()(uint256)
  is: '400000000000000000'
  says: a pass costs 0.4 ETH
  for:
  - evidence-2
  - what
- id: supply
  call: '0x8d15103820c2c4e06d4a2b38cf16b98e6854b94c'
  fn: totalSupply()(uint256)
  is: 0
  says: no pass is minted
  for:
  - evidence-2
  - what
- id: airdrop-src
  source: '0x8d15103820c2c4e06d4a2b38cf16b98e6854b94c'
  file: FreakyPass.sol
  lines:
  - 95
  - 98
  has: onlyManager
  says: airdrop mints passes for a manager without a signature
  for:
  - notes
- id: airdrop-ok
  call: '0x8d15103820c2c4e06d4a2b38cf16b98e6854b94c'
  data: '0xc204642c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111'
  from: '0x31f0d2eda49929a7e42f9d12e129e3a2a96eddcf'
  is: 0x
  says: an airdrop from the owner, a manager, succeeds
  for:
  - action
  - justification
  - what
- id: airdrop-no
  call: '0x8d15103820c2c4e06d4a2b38cf16b98e6854b94c'
  data: '0xc204642c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Managable: caller is not a manager'
  says: an airdrop from another caller is refused
  for:
  - notes
- id: owner
  call: '0x8d15103820c2c4e06d4a2b38cf16b98e6854b94c'
  fn: owner()(address)
  is: '0x31f0d2eda49929a7e42f9d12e129e3a2a96eddcf'
  says: the owner at the block
  for:
  - notes
- id: owner-code
  code: '0x31f0d2eda49929a7e42f9d12e129e3a2a96eddcf'
  is: empty
  says: the owner is an account with no code
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8d15103820c2c4e06d4a2b38cf16b98e6854b94c'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: spec
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'the pinned EIP text: ecrecover returns nothing when the recovered account has real code'
  for:
  - what
- id: who-sends
  source: '0x8d15103820c2c4e06d4a2b38cf16b98e6854b94c'
  file: 'FreakyPass.sol'
  line: 81
  has: 'if(_mintOperationHash(msg.sender, quantity, nonce) != hash) revert HashComparisonFailed();'
  says: 'the signed data names the caller, so the user sends the call'
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-8d151038, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17 (fixed-signer): the FreakyPass sale checks mint signatures with plain ECDSA
    (line 205) against one signer key set at deployment (line 59), which no function replaces; managers can still
    airdrop passes. One refuter agrees.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _isTrustedSigner (FreakyPass.sol:205) compares ECDSA.recover with _signerAddress, set only at line 59 (slot 9 unchanged); sale in whitelist stage, airdrop by owner succeeds"
  claims: "44335da8373400f77e8286539c34b1da3e79d249b747865f81bbdcdbb524c909"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "cf68e703795fc16aabe22e8cc0225ec73e4343186dd8314922c401f38b16c30c"
related: []
---

## What happens

FreakyPass sells a pass only with a signature from one key set at deployment, which no function replaces. Its sale is open at 0.4 ETH and no pass is minted. If the key's account takes real code, sales stop and buyers can't make it vouch; managers can still airdrop.

## Evidence

- [The sale's signature check](https://etherscan.io/address/0x8d15103820c2c4e06d4a2b38cf16b98e6854b94c#code) compares the ECDSA-recovered address with a signer set at deployment.
- [The contract](https://etherscan.io/address/0x8d15103820c2c4e06d4a2b38cf16b98e6854b94c#readContract) is in its whitelist stage at 0.4 ETH a pass, with none minted.

## Reviewer notes

### Mechanism

saleMint (FreakyPass.sol, lines 71-92) checks the stage, supply cap of 200, per-buyer limit and price, recomputes the mint hash from a salt, the buyer, chain id, stage, quantity and nonce, then requires _isTrustedSigner (line 205): ECDSA.recover(hash, signature) must equal _signerAddress. _signerAddress is a private variable initialised at line 59 to 0x4018433648f2a6db1014cbc3027aa950728607c2 (storage slot 9 at the block); no function in FreakyPass, Manageable or Ownable writes it, and the contract is not a proxy. A call at the block with the correct hash and a signature from another key reverts with InvalidSignature, so the recovery runs. The sale is in its whitelist stage (start times 1671714000 and 1682337600 are past), price 0.4 ETH, total supply 0. Managers (the owner 0x31f0d2eda49929a7e42f9d12e129e3a2a96eddcf is one) can airdrop passes without a signature (lines 95-104); a simulated airdrop from the owner succeeds and from another caller reverts. Managers can also change prices and stage start times, which could close the sale, but not the signer. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a setter for the signer: no function in FreakyPass.sol or Manageable.sol assigns _signerAddress; addManager, addManagers and removeManagers change only the manager list, which the old note took for the signer.
- Ruled out: an ERC-1271 path for a signer with code: _isTrustedSigner uses only ECDSA.recover (line 205).
- Ruled out: a signer already unset or a contract: slot 9 holds 0x4018433648f2a6db1014cbc3027aa950728607c2, which has no code and nonce 0 at the block (presumed live).
- Ruled out: a path closed for good: the sale is in its whitelist stage with 0 of 200 minted and the owner is an account with no code.
- Ruled out: a break with nobody migrating: ECDSA.recover uses the ecrecover builtin, which forwards all gas; no transaction of this address is listed to replay.
- Ruled out: a signature another party already holds and acted on: the signature is checked in the same call that mints.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
