---
id: vbmi-9dd9e2b2-signed-shortcut-lost
format: 2
title: vBMIV2 holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve call still works.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: "0x9dd9e2b26f75d42437582fcb354d567556343dae"
  name: "VBMI"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x731b170b83bf6acf35443df774b37b9a8fca5d01#code
  proxy_of: "0x731b170b83bf6acf35443df774b37b9a8fca5d01"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xdd4a6685eeb403d4f41bd42920cc7c9593c96640"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
sources:
- who: "skylenet:T-01a29634-496c-75e5-a034-31ba47e729d3, DeepSeek"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25f3a-cd7a, glm"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers the holder with the ecrecover precompile (ERC20PermitUpgradeable.sol:79,112) and requires the recovered address to equal the holder (line 80); the implementation code holds neither isValidSignature selector, so a holder whose account takes real code loses the signed permit path. approve sets the caller's allowance directly (ERC20Upgradeable.sol:140) with no signature, so the same act stays open by a direct call: PQ-19, a migration notice with nothing locked (impact liveness), judged as written against the study's text. The proxy runs this implementation (EIP-1967 slot) and a permit call through the proxy succeeded (tx 0x6a874da5), so the path is live at this address; no other finding covers the same issue."
  claims: "85a7020fef8bda7b5b1e0909cbb5722d21682b4c3fd5da11117173b537a8af64"
related: []
checks:
- id: permit-fn
  selector: '0x731b170b83bf6acf35443df774b37b9a8fca5d01'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit function
  for:
  - what
  - evidence-1
- id: approve-fn
  selector: '0x731b170b83bf6acf35443df774b37b9a8fca5d01'
  fn: approve(address,uint256)
  says: the implementation has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x731b170b83bf6acf35443df774b37b9a8fca5d01'
  file: contracts/tokens/erc20permit-upgradeable/ERC20PermitUpgradeable.sol
  line: 53
  has: permit
  says: permit is defined here
  for:
  - what
  - evidence-1
- id: recover
  source: '0x731b170b83bf6acf35443df774b37b9a8fca5d01'
  file: contracts/tokens/erc20permit-upgradeable/ERC20PermitUpgradeable.sol
  line: 79
  has: address signer = recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x731b170b83bf6acf35443df774b37b9a8fca5d01'
  file: contracts/tokens/erc20permit-upgradeable/ERC20PermitUpgradeable.sol
  line: 112
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses the ecrecover precompile
  for:
  - evidence-1
  - what
- id: match
  source: '0x731b170b83bf6acf35443df774b37b9a8fca5d01'
  file: contracts/tokens/erc20permit-upgradeable/ERC20PermitUpgradeable.sol
  line: 80
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x731b170b83bf6acf35443df774b37b9a8fca5d01'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  line: 140
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: no-1271
  bytecode: '0x731b170b83bf6acf35443df774b37b9a8fca5d01'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x731b170b83bf6acf35443df774b37b9a8fca5d01'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: impl
  storage: '0x9dd9e2b26f75d42437582fcb354d567556343dae'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000731b170b83bf6acf35443df774b37b9a8fca5d01'
  says: the proxy runs the VBMI implementation
  for:
  - what
  - notes
- id: admin
  storage: '0x9dd9e2b26f75d42437582fcb354d567556343dae'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000dd4a6685eeb403d4f41bd42920cc7c9593c96640'
  says: the proxy has an admin that can upgrade it
  for:
  - notes
- id: supply
  call: '0x9dd9e2b26f75d42437582fcb354d567556343dae'
  fn: totalSupply()(uint256)
  is: 213263006445627406411940
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0x9dd9e2b26f75d42437582fcb354d567556343dae'
  fn: symbol()(string)
  is: vBMIV2
  says: the token's symbol is vBMIV2
  for:
  - what
- id: permit-tx
  tx: '0x6a874da5a5bc9f7dd52ec07152479972005f96a5bcd8afc752a1b3efcb6cb81e'
  to: '0x9dd9e2b26f75d42437582fcb354d567556343dae'
  ok: true
  says: a permit call on the proxy succeeded and recovered the holder
  for:
  - evidence-3
  - what
---

## What happens

vBMIV2 is an upgradeable voting token. Its permit recovers the holder's address with ECDSA only, while approve sets an allowance directly. A holder whose account takes real code loses permit and keeps approve.

## Evidence

- [permit](https://etherscan.io/address/0x731b170b83bf6acf35443df774b37b9a8fca5d01#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x731b170b83bf6acf35443df774b37b9a8fca5d01#code) sets the caller's own allowance without a signature.
- [permit call](https://etherscan.io/tx/0x6a874da5a5bc9f7dd52ec07152479972005f96a5bcd8afc752a1b3efcb6cb81e) on the proxy succeeded and recovered the holder's address.

## Reviewer notes

### Mechanism

The proxy 0x9dd9e2b2 delegatecalls the VBMI implementation 0x731b170b, which is initialized (slot 0 = 1) and has a total supply of 213,263,006,445,627,406,411,940 base units. permit (contracts/tokens/erc20permit-upgradeable/ERC20PermitUpgradeable.sol, line 53) builds the EIP-2612 digest and recovers the signer on line 79; ecrecover is on line 112 and the recovered address must equal the holder on line 80 before the allowance is set. approve (@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol, line 140) sets the caller's own allowance. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its permit signature is refused; a delegated account still recovers. Transfers revert in this implementation ("VBMI: Currently transfer is blocked"), so the allowance cannot be spent while this implementation is active; the proxy is upgradeable (EIP-1967 admin 0xdd4a6685), so an upgrade can enable transfers, and the permit path is the signed shortcut this card is about.

### Checks

- Header facts: this address alone, at block 26,438,999; the proxy runs implementation 0x731b170b; the admin is 0xdd4a6685; total supply 213,263,006,445,627,406,411,940 base units; symbol vBMIV2.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the implementation code, and permit has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 213,263,006,445,627,406,411,940 base units, and the sample transaction called permit through the proxy.
- The removed row for the implementation 0x731b170b said VBMI has no holder and the code cannot be upgraded, and that a proxy running it needs its own row. At this proxy holders exist, the proxy has an EIP-1967 admin, and a permit call succeeded through it, so the removal does not cover this address.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26438999.
