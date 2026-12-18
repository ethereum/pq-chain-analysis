---
id: contract-645d255d-signed-shortcut-lost
format: 2
title: BELIEVERS holders whose accounts take real code lose signed permit approvals
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit stops for a holder whose account takes real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x645d255db5c81f89d32eccfcf89026a2035afa58'
  code: bytecode
  code_url: https://etherscan.io/address/0x645d255db5c81f89d32eccfcf89026a2035afa58#code
  copies: 2
  family: dd1615439b2c6b97d77cf62a210cfafa
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Approve spenders with a direct approve call, not a permit signature, once your account takes real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x645d255db5c81f89d32eccfcf89026a2035afa58'
  has: 60015afa156105105773ffffffffffffffffffffffffffffffffffffffff5f51168015158061050757
  says: the code calls the ecrecover precompile (address 1) with all gas, masks the result and requires it non-zero
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x645d255db5c81f89d32eccfcf89026a2035afa58'
  has: 5b5082811461046156
  says: the recovered address is then compared for equality with the owner before the approval is written
  for:
  - evidence-1
  - justification
  - what
- id: invalid-signer
  bytecode: '0x645d255db5c81f89d32eccfcf89026a2035afa58'
  has: 494e56414c49445f5349474e4552
  says: the code holds the INVALID_SIGNER revert reason used when the comparison fails
  for:
  - evidence-1
- id: permit
  selector: '0x645d255db5c81f89d32eccfcf89026a2035afa58'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token has an EIP-2612 permit function
  for:
  - justification
  - what
- id: no-1271
  selector: '0x645d255db5c81f89d32eccfcf89026a2035afa58'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: approve
  call: '0x645d255db5c81f89d32eccfcf89026a2035afa58'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0x9710415b4a44b22d2dfd10d294bffa9a10b6b41f'
  is: 'true'
  says: a holder can approve a spender by a direct call without any signature
  for:
  - action
  - justification
  - what
- id: creator
  call: '0x645d255db5c81f89d32eccfcf89026a2035afa58'
  fn: creator()(address)
  is: '0x9710415b4a44b22d2dfd10d294bffa9a10b6b41f'
  says: the token names this account its creator
  for:
  - evidence-2
- id: creator-nonces
  call: '0x645d255db5c81f89d32eccfcf89026a2035afa58'
  fn: nonces(address)(uint256)
  args:
  - '0x9710415b4a44b22d2dfd10d294bffa9a10b6b41f'
  is: '3'
  says: three permits signed by the creator have been used
  for:
  - evidence-2
- id: holder
  call: '0x645d255db5c81f89d32eccfcf89026a2035afa58'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9710415b4a44b22d2dfd10d294bffa9a10b6b41f'
  is: '727418565867'
  says: token balances belong to holder accounts
  for:
  - whose
- id: holder-eoa
  code: '0x9710415b4a44b22d2dfd10d294bffa9a10b6b41f'
  is: empty
  says: the creator's account has no code at the block
  for:
  - evidence-2
  - whose
- id: no-proxy
  storage: '0x645d255db5c81f89d32eccfcf89026a2035afa58'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: no-upgrade
  selector: '0x645d255db5c81f89d32eccfcf89026a2035afa58'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-645d255d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BELIEVERS (unverified, bytecode): solmate-style permit, ecrecover with all gas, signer must be
    the owner, no ERC-1271; direct approve works; creator used 3 permit nonces. PQ-19 notice, INFORMATIONAL (was
    LOW); candidate on bytecode. Refuter agreed.'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode permit reverts INVALID_SIGNER unless ecrecover equals owner; approve direct; creator nonces read; checks pass"
  claims: "a89e33e0f0cd434d860143ff7e7fa315d42d4f0a5264ba02b74492b5c55488bb"
- who: "skylenet:T-01a2645f-2eb8-7158-bd60-437e93290338, Anthropic Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: one ecrecover with all gas compared to owner, INVALID_SIGNER; 0x1626ba7e and 0x0b135d3f both absent; approve from the creator returns true; no ETH"
  claims: "a89e33e0f0cd434d860143ff7e7fa315d42d4f0a5264ba02b74492b5c55488bb"
- who: "skylenet:T-01a26608-2e5f-7085-9286-4aa73d0398a9, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit reverts INVALID_SIGNER on a wrong signature; no 1626ba7e, 20c13b0b or OZ 5.6 form 0b135d3f in the 6,622 bytes; a direct approve works; the creator's 3 used permits show the path live"
  claims: "a89e33e0f0cd434d860143ff7e7fa315d42d4f0a5264ba02b74492b5c55488bb"
related: []
---

## What happens

The BELIEVERS token lets a holder approve a spender by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and direct approve calls still work.

## Evidence

- The token's [bytecode](https://etherscan.io/address/0x645d255db5c81f89d32eccfcf89026a2035afa58#code) recovers the permit signer with ecrecover and reverts with INVALID_SIGNER unless it is the owner.
- Its creator, an [account](https://etherscan.io/address/0x9710415b4a44b22d2dfd10d294bffa9a10b6b41f) without code, has used three permit nonces.

## Reviewer notes

### Mechanism

Unverified code in the shape of solmate's ERC20 permit (selector 0xd505accf). It checks the deadline (PERMIT_DEADLINE_EXPIRED), builds the EIP-712 digest from DOMAIN_SEPARATOR and nonces[owner]++, calls the ecrecover precompile (address 1) with all gas at offset 0x438, masks the result, requires it non-zero and equal to the owner argument (offsets 0x459-0x50f), else reverts with INVALID_SIGNER; on success it writes allowance[owner][spender] and emits Approval. approve(address,uint256) (0x095ea7b3) sets the caller's allowance directly. There is one ecrecover in the code and no ERC-1271 path. The address is not a proxy and has no upgrade function. It holds no ETH or priced tokens; the supply (1e27) is held by its holders.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the code has one recovery, the permit's, and no isValidSignature selector.
- Ruled out: a fixed gas amount: the STATICCALL to the precompile passes GAS, all remaining gas.
- Ruled out: a lost act: approve by direct call sets the same allowance (eth_call of approve from the creator returns true).
- Ruled out: the other address running this code is a separate copy and is not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
