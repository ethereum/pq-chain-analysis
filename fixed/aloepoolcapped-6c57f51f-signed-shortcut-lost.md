---
id: aloepoolcapped-6c57f51f-signed-shortcut-lost
format: 2
title: Aloe V1 share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6c57f51f88b1898967734d8117c854c15810ff40'
  name: AloePoolCapped
  code: verified
  code_url: https://etherscan.io/address/0x6c57f51f88b1898967734d8117c854c15810ff40#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: base
  source: '0x6c57f51f88b1898967734d8117c854c15810ff40'
  file: contracts/AloePoolERC20.sol
  line: 6
  has: contract AloePoolERC20 is ERC20Permit {
  says: the pool's share token is an OpenZeppelin ERC20Permit
  for:
  - what
- id: token-name
  source: '0x6c57f51f88b1898967734d8117c854c15810ff40'
  file: contracts/AloePoolERC20.sol
  line: 7
  has: ERC20("Aloe V1", "ALOE-V1")
  says: the verified source names the share token Aloe V1, symbol ALOE-V1
  for:
  - what
- id: permit-fn
  selector: '0x6c57f51f88b1898967734d8117c854c15810ff40'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x6c57f51f88b1898967734d8117c854c15810ff40'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
  - what
- id: recover
  source: '0x6c57f51f88b1898967734d8117c854c15810ff40'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  lines:
  - 57
  - 58
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit requires the ECDSA-recovered address to equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x6c57f51f88b1898967734d8117c854c15810ff40'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 79
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - evidence-1
  - what
- id: allowance
  source: '0x6c57f51f88b1898967734d8117c854c15810ff40'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 60
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance
  for:
  - what
- id: approve-body
  source: '0x6c57f51f88b1898967734d8117c854c15810ff40'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 130
  - 131
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x6c57f51f88b1898967734d8117c854c15810ff40'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6c57f51f88b1898967734d8117c854c15810ff40'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: all-gas
  bytecode: '0x6c57f51f88b1898967734d8117c854c15810ff40'
  has: 855afa
  says: the precompile call passes all remaining gas (DUP6 GAS STATICCALL)
  for:
  - notes
- id: no-upgrade
  selector: '0x6c57f51f88b1898967734d8117c854c15810ff40'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: mint
  source: '0x6c57f51f88b1898967734d8117c854c15810ff40'
  file: contracts/AloePool.sol
  line: 206
  has: _mint(msg.sender, shares);
  says: shares are minted to the depositor
  for:
  - notes
- id: supply
  call: '0x6c57f51f88b1898967734d8117c854c15810ff40'
  fn: totalSupply()(uint256)
  is: '0'
  says: no ALOE-V1 shares exist at the block
  for:
  - what
- id: code-here-notes
  code: '0x6c57f51f88b1898967734d8117c854c15810ff40'
  is: contract
  says: the address holds the code the notes describe
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6c57f51f, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-105, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open. AloePoolCapped (verified); no shares at the block, so whose empty; project dropped (no line names the
    team). Refuter agreed; card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit needs ECDSA.recover == owner (draft-ERC20Permit.sol:57-58, ecrecover ECDSA.sol:79), no 1271 selector; approve (ERC20.sol:130-131) stays; totalSupply 0 read"
  claims: "03f2850f5432a6da138a9f00f1b6964d10227fd446e9f5d2cd426ba8a7e0b191"
related: []
---

## What happens

This Aloe V1 pool lets a holder approve a spender of its ALOE-V1 shares with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. At the block no shares exist, so no holder relies on it yet.

## Evidence

- [permit](https://etherscan.io/address/0x6c57f51f88b1898967734d8117c854c15810ff40#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x6c57f51f88b1898967734d8117c854c15810ff40#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

AloePoolCapped inherits AloePool, which inherits AloePoolERC20, an OpenZeppelin ERC20Permit named 'Aloe V1' (ALOE-V1). permit (draft-ERC20Permit.sol, lines 40-61) builds the EIP-712 digest with the owner's nonce, recovers the signer with ECDSA.recover (ecrecover, ECDSA.sol line 79, which also refuses address zero), requires it to equal owner (line 58) and sets allowance[owner][spender] through _approve (line 60). approve and increaseAllowance (ERC20.sol lines 130-133, 170-173) set the caller's own allowance with no signature. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. Shares are minted to the depositor in deposit (AloePool.sol line 206) and burned from the caller in withdraw (line 295), so they would be users' claims on the pool; totalSupply is 0 at the block. The precompile call forwards all remaining gas (GAS before STATICCALL), so nothing breaks under the change with nobody migrating.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, and permit has no such branch.
- Ruled out: another signed function: the only ecrecover in the sources is OpenZeppelin ECDSA, used only by permit; the runtime code has exactly one call shaped like the precompile call (DUP6 GAS STATICCALL, once).
- Ruled out: a fixed gas amount: that call passes GAS, all remaining gas, so the higher recovery price does not break it.
- Ruled out: an upgrade path: the address is not a proxy, and the code has no upgradeTo selector and no DELEGATECALL or SELFDESTRUCT.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
