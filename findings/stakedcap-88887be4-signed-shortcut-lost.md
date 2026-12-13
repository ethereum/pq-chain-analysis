---
id: stakedcap-88887be4-signed-shortcut-lost
format: 2
title: stcUSD holders whose accounts take real code lose permit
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
  address: '0x88887be419578051ff9f4eb6c858a951921d8888'
  name: StakedCap
  project: cap-labs
  code: verified
  code_url: https://etherscan.io/address/0x42c0e0ef7c2f35de073f4d6f9c0e4483429c3d31#code
  proxy_of: '0x42c0e0ef7c2f35de073f4d6f9c0e4483429c3d31'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 1
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: symbol
  call: '0x88887be419578051ff9f4eb6c858a951921d8888'
  fn: symbol()(string)
  is: stcUSD
  says: the token's symbol is stcUSD
  for:
  - what
  - whose
- id: supply
  call: '0x88887be419578051ff9f4eb6c858a951921d8888'
  fn: totalSupply()(uint256)
  is: '50540158947161174867120618'
  says: 'the token has holders at this address: it is in use here'
  for:
  - what
  - whose
- id: permit-fn
  selector: '0x42c0e0ef7c2f35de073f4d6f9c0e4483429c3d31'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x42c0e0ef7c2f35de073f4d6f9c0e4483429c3d31'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x42c0e0ef7c2f35de073f4d6f9c0e4483429c3d31'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x42c0e0ef7c2f35de073f4d6f9c0e4483429c3d31'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: recover
  source: '0x42c0e0ef7c2f35de073f4d6f9c0e4483429c3d31'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 66
  - 69
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x42c0e0ef7c2f35de073f4d6f9c0e4483429c3d31'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 149
  - 153
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: team
  source: '0x42c0e0ef7c2f35de073f4d6f9c0e4483429c3d31'
  file: contracts/token/StakedCap.sol
  line: 18
  has: Cap Labs
  says: the verified source names Cap Labs as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-88887be4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: stcUSD (Cap Labs StakedCap proxy): OpenZeppelin ECDSA-only permit, no ERC-1271 selector; direct
    approve still works. Breaks only if a holder moves to real code. LOW to INFORMATIONAL, PQ-19 migration notice.
    Project cap-labs from the @author line; whose users (depositors'' cUSD, unpriced). Refuter agrees.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: permit recovers via ECDSA and requires signer==owner (ERC20PermitUpgradeable.sol:66-69) with no 1271 path, while approve (ERC20Upgradeable.sol:149-153) stays direct; supply shows use"
  claims: "dec8f033c96d44b00d38dea921fb71dd4463c591aab88f816d41e754fecfbcc7"
related: []
---

## What happens

The stcUSD vault token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x42c0e0ef7c2f35de073f4d6f9c0e4483429c3d31#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x42c0e0ef7c2f35de073f4d6f9c0e4483429c3d31#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy running StakedCap, an ERC-4626 vault over cUSD with OpenZeppelin's ERC20PermitUpgradeable. permit (ERC20PermitUpgradeable.sol, lines 49-72) builds the EIP-712 digest, recovers the signer with ECDSA.recover (line 66) and requires it to equal owner (line 67) before _approve. approve (ERC20Upgradeable.sol, lines 149-153) sets the caller's own allowance. Under EIP-8151 the recovery returns nothing for an account with real code, so such a holder's permit reverts; an EIP-7702 delegated account still recovers. Deposits, withdrawals and transfers are direct calls and need no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the implementation's code, and permit has no such branch.
- Ruled out: another signed function: nothing in the contracts directory (StakedCap, Access) recovers a signature; permit is the only caller of ECDSA.
- Ruled out: an unused address: totalSupply() at this proxy is 50,540,158,947,161,174,867,120,618 base units at the block, so it is in use.
- Ruled out: a gas fault that breaks by itself: OpenZeppelin's ECDSA calls ecrecover with all gas, no fixed amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
