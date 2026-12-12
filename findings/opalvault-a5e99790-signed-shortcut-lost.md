---
id: opalvault-a5e99790-signed-shortcut-lost
format: 2
title: OpalVault holders whose accounts take real code lose permit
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
  address: '0xa5e99790bb1417a07b7fdbfe3f353a72d2ec2cff'
  name: OpalVault
  code: verified
  code_url: https://etherscan.io/address/0xa5e99790bb1417a07b7fdbfe3f353a72d2ec2cff#code
  copies: 9
  family: 0041c3e9be8755298641e2ed03a183b0
  upgradeable: 'no'
  admin: '0x0b282bbc8d61d67b41a86d765728f8d0b5b6cf41'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders, when the vault is seeded, that permit stops once their account takes real code; a direct approve
  call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xa5e99790bb1417a07b7fdbfe3f353a72d2ec2cff'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0xa5e99790bb1417a07b7fdbfe3f353a72d2ec2cff'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: permit-fn
  selector: '0xa5e99790bb1417a07b7fdbfe3f353a72d2ec2cff'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xa5e99790bb1417a07b7fdbfe3f353a72d2ec2cff'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - evidence-2
  - what
- id: permit-deadline
  source: '0xa5e99790bb1417a07b7fdbfe3f353a72d2ec2cff'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 58
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: the only time gate is the caller-set deadline
  for:
  - what
- id: permit-nonce
  source: '0xa5e99790bb1417a07b7fdbfe3f353a72d2ec2cff'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 60
  has: _useNonce(owner)
  says: the digest uses the holder's current nonce
  for:
  - notes
- id: permit-recover
  source: '0xa5e99790bb1417a07b7fdbfe3f353a72d2ec2cff'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: permit-match
  source: '0xa5e99790bb1417a07b7fdbfe3f353a72d2ec2cff'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xa5e99790bb1417a07b7fdbfe3f353a72d2ec2cff'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 67
  has: _approve(owner, spender, value);
  says: permit then sets the holder's allowance
  for:
  - notes
- id: approve-body
  source: '0xa5e99790bb1417a07b7fdbfe3f353a72d2ec2cff'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 136
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-inner
  source: '0xa5e99790bb1417a07b7fdbfe3f353a72d2ec2cff'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 312
  has: _allowances[owner][spender] = amount;
  says: the allowance is written without a signature
  for:
  - evidence-2
- id: shares
  source: '0xa5e99790bb1417a07b7fdbfe3f353a72d2ec2cff'
  file: contracts/common/OrigamiTokenizedBalanceSheetVault.sol
  line: 604
  has: _mint(receiver, shares);
  says: joins mint the vault's ERC20 shares
  for:
  - what
- id: spend-allowance
  source: '0xa5e99790bb1417a07b7fdbfe3f353a72d2ec2cff'
  file: contracts/common/OrigamiTokenizedBalanceSheetVault.sol
  line: 732
  has: _spendAllowance(sharesOwner, caller, shares);
  says: a spender with allowance can exit the holder's shares
  for:
  - notes
- id: permit-live
  call: '0xa5e99790bb1417a07b7fdbfe3f353a72d2ec2cff'
  data: '0xd505accf000000000000000000000000158c2ec31205e1156524a091587c81b7a7a68ef8000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bb61c16b33d55cde14be967d4f09f1d90c8cf5e4400899d14b6cd3175abbdb58b7f26adace87dc551bdb323bd6a564c58d6240e33ed4a1964749c0faf5f871059'
  from: '0x000000000000000000000000000000000000bEEF'
  is: 0x
  says: 'a correctly signed permit executes at the block: the path is live'
  for:
  - what
- id: permit-wrong-signer
  call: '0xa5e99790bb1417a07b7fdbfe3f353a72d2ec2cff'
  data: '0xd505accf000000000000000000000000158c2ec31205e1156524a091587c81b7a7a68ef8000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001be9f58af8e22ae6af3ee6912e1949d114bbc486a437b06cd8d083ad60048188461ad58cb9773399d3216d4a320ed8d0ccea8419647765500a0d68979929fb5463'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'a signature by another key is refused with ERC20Permit: invalid signature'
  for:
  - what
- id: supply
  call: '0xa5e99790bb1417a07b7fdbfe3f353a72d2ec2cff'
  fn: totalSupply()(uint256)
  is: 0
  says: the vault has no shares at the block
  for:
  - evidence-3
  - what
- id: max-supply
  call: '0xa5e99790bb1417a07b7fdbfe3f353a72d2ec2cff'
  fn: maxTotalSupply()(uint256)
  is: 0
  says: the vault's supply cap is zero at the block
  for:
  - notes
- id: manager
  call: '0xa5e99790bb1417a07b7fdbfe3f353a72d2ec2cff'
  fn: manager()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no manager is set at the block
  for:
  - what
- id: teleporter
  call: '0xa5e99790bb1417a07b7fdbfe3f353a72d2ec2cff'
  fn: teleporter()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no teleporter is set at the block
  for:
  - notes
- id: owner
  call: '0xa5e99790bb1417a07b7fdbfe3f353a72d2ec2cff'
  fn: owner()(address)
  is: '0x0b282bbc8d61d67b41a86d765728f8d0b5b6cf41'
  says: the owner is this Safe at the block
  for:
  - notes
- id: owner-code
  code: '0x0b282bbc8d61d67b41a86d765728f8d0b5b6cf41'
  is: contract
  says: 'the owner address holds code: it is not a dead address'
  for:
  - notes
- id: owner-version
  call: '0x0b282bbc8d61d67b41a86d765728f8d0b5b6cf41'
  fn: VERSION()(string)
  is: 1.4.1
  says: the owner is a Safe 1.4.1
  for:
  - notes
- id: owner-threshold
  call: '0x0b282bbc8d61d67b41a86d765728f8d0b5b6cf41'
  fn: getThreshold()(uint256)
  is: 1
  says: the owner Safe's threshold is 1, so it can act
  for:
  - notes
- id: eip-8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change returns the address only for empty code or a 7702 delegation
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a5e99790, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OpalVault''s ECDSA permit is its only signature path (no ERC-1271 selector in 23,806 bytes),
    and a direct approve stays open, so a holder loses only the signed approval, and only by moving its own account
    to real code. Re-rated LOW to INFORMATIONAL (migration notice, PQ-19). Dormant, not closed: supply 0, manager
    and teleporter unset, but the owner Safe (threshold 1) can setManager and seed. Refuter agreed; no corrections.
    Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit is the only signature-recovering path, a valid one executes at the block, approve works unsigned, no 1271; dormant (supply 0, manager unset) with the owner Safe able to seed"
  claims: "92d581a3e0b86ff529fe867283cc7047217996fd237907d5fd87a747e732d253"
related: []
---

## What happens

The vault's share token takes ECDSA permits: a holder signs an approval, anyone submits. The signed path is live: no pause or role gate. A holder whose account takes real code loses permit (an EIP-7702 delegation still works); approve still works. The vault is dormant: no shares and no manager.

## Evidence

- [permit](https://etherscan.io/address/0xa5e99790bb1417a07b7fdbfe3f353a72d2ec2cff#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xa5e99790bb1417a07b7fdbfe3f353a72d2ec2cff#code) sets the caller's own allowance without a signature.
- [totalSupply](https://etherscan.io/address/0xa5e99790bb1417a07b7fdbfe3f353a72d2ec2cff#readContract) is 0 at the block: the vault has no shares.

## Reviewer notes

### Mechanism

ERC20Permit.permit (@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol, line 49) checks the caller-set deadline (line 58), builds the digest with _useNonce(owner) (line 60), recovers the signer with ECDSA.recover (line 64) and requires it to equal the holder (line 65), then _approve (line 67) writes _allowances[owner][spender] (ERC20.sol, line 312). No pause, role or supply check stands on this path. ERC20.approve (line 136) sets the caller's own allowance directly. Neither isValidSignature selector is in the code, so the holder's account is never asked. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers. At the block totalSupply and maxTotalSupply are 0, manager and teleporter are unset, and the owner is a Safe 1.4.1 with one owner and threshold 1, so the vault is dormant, not closed: setManager (contracts/investments/opal/OpalVault.sol, line 62) and seed (contracts/common/OrigamiTokenizedBalanceSheetVault.sol, line 91) are onlyElevatedAccess. A correctly signed permit executes at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the code, and permit has no such branch.
- Ruled out: another signed function: the only recovery in the verified source is permit's ECDSA.recover.
- Ruled out: a closed signed path: permit has no modifier and a correctly signed permit executes at the block, so the path is live.
- Ruled out: an implementation or a retired copy: this address is not a proxy; its code is its own and no proxy runs it.
- Ruled out: the eight other addresses that run this code: this card is this address's own state and use; they are their own rows.
- Ruled out: a vault that can never start: the owner is a Safe 1.4.1 with threshold 1, and setManager and seed are onlyElevatedAccess, so the vault is dormant, not closed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
