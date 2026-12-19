---
id: fiscstaking-9bcafa98-signed-shortcut-lost
format: 2
title: FISCStaking stakers whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9bcafa98867bb972a9a2ae53bb228c96e3f71187'
  name: FISCStaking
  code: verified
  code_url: https://etherscan.io/address/0x9bcafa98867bb972a9a2ae53bb228c96e3f71187#code
  copies: 2
  family: 7a349b80bf42ab0d2c6fb651797ce189
  upgradeable: 'no'
  admin: '0xd27d6e576e1d9b65dcb4d30970ba31fcea7bb12e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 90
impact: liveness
action: Tell depositors that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x9bcafa98867bb972a9a2ae53bb228c96e3f71187'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9bcafa98867bb972a9a2ae53bb228c96e3f71187'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x9bcafa98867bb972a9a2ae53bb228c96e3f71187'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x9bcafa98867bb972a9a2ae53bb228c96e3f71187'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x9bcafa98867bb972a9a2ae53bb228c96e3f71187'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 49
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x9bcafa98867bb972a9a2ae53bb228c96e3f71187'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x9bcafa98867bb972a9a2ae53bb228c96e3f71187'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x9bcafa98867bb972a9a2ae53bb228c96e3f71187'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  line: 136
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: symbol
  call: '0x9bcafa98867bb972a9a2ae53bb228c96e3f71187'
  fn: symbol()(string)
  is: sFISC
  says: the share token's symbol is sFISC
  for:
  - what
- id: supply
  call: '0x9bcafa98867bb972a9a2ae53bb228c96e3f71187'
  fn: totalSupply()(uint256)
  is: '0'
  says: the vault has issued no shares at the block
  for:
  - what
- id: max-deposit
  call: '0x9bcafa98867bb972a9a2ae53bb228c96e3f71187'
  fn: maxDeposit(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: the deposit limit is the maximum, so deposits are open
  for:
  - what
- id: deposit-sim
  call: '0x9bcafa98867bb972a9a2ae53bb228c96e3f71187'
  fn: deposit(uint256,address)(uint256)
  args:
  - 1000000000000000000
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000001'
  override:
    '0xcad51a95ad91fe0912df7b5f5150f622a7fadafd':
      stateDiff:
        '0xada5013122d395ba3c54772283fb069b10426056ef8ca54750cb9bb552a59e7d': '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
        '0xabc24102c7d297a1f18133dab83d8b688195936a43d1e8dc15ad4bc15e273eee': '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  is: '1000000000000000000'
  says: with a FISC balance and allowance set by override, a deposit of 1 FISC from 0x0000000000000000000000000000000000000001
    mints 1e18 shares
  for:
  - what
- id: asset
  call: '0x9bcafa98867bb972a9a2ae53bb228c96e3f71187'
  fn: asset()(address)
  is: '0xCad51A95aD91fe0912dF7B5F5150F622A7fAdaFd'
  says: the vault's asset is the FISC token
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9bcafa98, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FISCStaking''s sFISC share is an OpenZeppelin ERC20Permit: permit recovers with ECDSA and requires
    the holder, with no ERC-1271 selector, while approve is the plain public ERC20 body (not overridden) and stays
    open. A real permit succeeds at the block; the vault is dormant but restartable (totalSupply and totalAssets
    0, maxDeposit the maximum, no pause, a deposit sim mints shares). Re-rated LOW to INFORMATIONAL (migration notice,
    PQ-19), confirmed from source. The other address running this code (0xE3722754) is added as its own row. Refuter
    agreed; no corrections. Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the sFISC permit recovers with ECDSA and requires the holder, with no ERC-1271 selector; approve stays open and is not overridden; supply is 0 and a deposit sim mints shares, so the path opens with the first deposit"
  claims: "7b6f74b8fd226a79b6ea1f826ad38a73043a5c0e64a66be3909f1151170a9d72"
related: []
---

## What happens

FISCStaking's sFISC share token lets a holder approve a spender by ECDSA permit or by a direct approve call. No shares exist at the block; the vault takes FISC deposits. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0x9bcafa98867bb972a9a2ae53bb228c96e3f71187#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x9bcafa98867bb972a9a2ae53bb228c96e3f71187#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

FISCStaking is an ERC-4626 vault (src/FISCStaking.sol, line 21; constructor line 162) whose share token is OpenZeppelin's ERC20Permit. permit (lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol, lines 49-68) builds the EIP-712 digest with the holder's nonce, recovers the signer with ECDSA.recover (line 64) and reverts unless it equals the holder (line 65), then writes the allowance (line 67). Nothing asks the holder's account: neither ERC-1271 selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so permit reverts for that holder; an EIP-7702 delegation still recovers. approve (lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol, line 136) sets the caller's own allowance with no signature, and FISCStaking does not override approve; its before-transfer hook runs on transfers only, so approvals are not gated. State at the block: totalSupply and totalAssets are 0, so no shares and no holder exist; maxDeposit is the maximum, and a deposit of 1 FISC from 0x…0001 with its FISC balance and allowance set by override mints 1e18 shares, so the permit path opens with the first deposit.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, and permit has no such branch.
- Ruled out: another signed function: no function in the source recovers a signature except permit and the ECDSA library it calls.
- Ruled out: a pause or a closed deposit path: the source has no pause or whenNotPaused, maxDeposit is the maximum, and a deposit of 1 FISC with balance and allowance set by override mints 1e18 shares.
- Ruled out: a rated issue beside the notice: no gas amount is fixed in the code (ECDSA.recover forwards all gas) and nothing is locked (approve needs no signature); the dossier lists no replay of this family.
- Ruled out: a signature another party holds (PQ-15): permit is checked in the same call that sets the allowance, so no other party relies on it first.
- Ruled out: a user call in the 90-day window: Blockscout lists three transactions to this address in all (its deployment on 2025-12-19, setCooldownDuration and updateVestingPeriod on 2026-02-13) and the vault emitted no logs in three sampled 1,000-block windows; the dossier's 90-day count of 90 does not match the chain.
- Ruled out: a copy in use beside this one: the other address running this code, 0xE3722754B65dc251D8A17890C10741A0725f10A0, also has zero supply and zero assets at the block, and it stakes another FISC token (0xE233ae94D1CBFa99AC13474673086eB459924B82).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
