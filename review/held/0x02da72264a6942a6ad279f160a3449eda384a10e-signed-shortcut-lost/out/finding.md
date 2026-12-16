---
id: stablecoin-02da7226-signed-shortcut-lost
format: 2
title: Stablecoin permit fails for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A way of signing is lost for holders whose accounts take real code; approve by direct call remains,
  nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x02da72264a6942a6ad279f160a3449eda384a10e'
  name: Stablecoin
  code: verified
  code_url: https://etherscan.io/address/0x5680d0dba7a8f8ad218d8290d9890809c308174f#code
  proxy_of: '0x5680d0dba7a8f8ad218d8290d9890809c308174f'
  copies: 11
  family: cb0d874edd67636b736475e1f6d3522b
  upgradeable: 'yes'
  admin: '0x0a74a3405a4451cbfc219c29923aeb227e4dca56'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that a permit call fails once their account takes real code; approve by direct call still works.
evidence_level: source
checks:
- id: permit
  source: '0x5680d0dba7a8f8ad218d8290d9890809c308174f'
  file: draft-ERC20PermitUpgradeable.sol
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signercheck
  source: '0x5680d0dba7a8f8ad218d8290d9890809c308174f'
  file: draft-ERC20PermitUpgradeable.sol
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit requires the recovered address to equal the holder argument
  for:
  - evidence-1
  - what
- id: approve
  source: '0x5680d0dba7a8f8ad218d8290d9890809c308174f'
  file: ERC20Upgradeable.sol
  lines:
  - 141
  - 142
  has: function approve(address spender, uint256 amount) public virtual override returns (bool)
  says: approve sets the allowance for the caller, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x02da72264a6942a6ad279f160a3449eda384a10e'
  fn: totalSupply()(uint256)
  is: 0
  says: no token exists at the block
  for:
  - evidence-3
  - what
- id: mint
  source: '0x5680d0dba7a8f8ad218d8290d9890809c308174f'
  file: Stablecoin.sol
  line: 99
  has: function mint(uint256 amount) external onlyOwner returns (bool)
  says: minting is owner-only
  for:
  - what
- id: owner
  call: '0x02da72264a6942a6ad279f160a3449eda384a10e'
  fn: owner()(address)
  is: '0x98a85524370aff7226e541f24702ec05456df2e3'
  says: the owner that can mint and pause
  for:
  - what
- id: paused
  call: '0x02da72264a6942a6ad279f160a3449eda384a10e'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - evidence-3
- id: bridge
  call: '0x02da72264a6942a6ad279f160a3449eda384a10e'
  fn: nonce()(uint256)
  is: 0
  says: the bridge mint and burn sequence is still 0
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

A holder sets a spender allowance by signed permit or by calling approve. Permit recovers the holder's address with ecrecover, which returns nothing for accounts with real code, so those holders cannot use permit; approve still works. Nothing is minted at the block (supply 0); the owner can mint.

## Evidence

- The [permit function](https://etherscan.io/address/0x5680d0dba7a8f8ad218d8290d9890809c308174f#code) recovers the holder's address with ecrecover and requires it to equal the holder argument.
- approve sets an allowance for the calling account with no signature ([verified source](https://etherscan.io/address/0x5680d0dba7a8f8ad218d8290d9890809c308174f#code)).
- At the block [totalSupply](https://etherscan.io/address/0x02da72264a6942a6ad279f160a3449eda384a10e#readContract) reads 0 and the token is not paused.

## Reviewer notes

### Mechanism

initialize() names the token and sets the caller as owner and auto owner; the code is OpenZeppelin's upgradeable ERC20 with permit, behind an upgradeable proxy. permit(owner, spender, value, deadline, v, r, s) checks the deadline, hashes the permit struct with the stored domain, recovers the signer with ecrecover and requires the recovered address to equal the owner argument, then sets the approval. There is no ERC-1271 branch, so a holder whose account takes real code recovers nothing and the permit call reverts; an EIP-7702 delegation still recovers. approve(spender, amount) sets the allowance for the caller with no signature, gated only by the pause and freeze checks. mint() is owner-only; autoMint and autoBurn run only for the auto owner against a sequence counter and a per-mint limit. At block 26,438,999 the supply is 0, the bridge sequence is 0, the auto-mint limit is 0, the token is not paused, and owner and auto owner are 0x98a85524370afF7226E541F24702ec05456Df2e3; the proxy's admin slot holds 0x0a74a3405a4451cbfc219c29923aeb227e4dca56. The study's row covers 11 addresses with this code; the facts and state reads here are this address's own.

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: An ERC-1271 path for holders whose accounts hold code: permit compares the recovered address with the holder argument and reverts otherwise; no isValidSignature check exists in the verified source.
- Ruled out: A second signed path: the only signature recovery in the verified source is the permit one; no other function takes v, r, s.
- Ruled out: The implementation in use alone: its constructor disables initializers, and the row's address is the proxy that points at it.

### Questions

- Which of the 11 addresses that run this code are in use: the dossier lists no copies and the study's 13 transactions in 90 days covered the 11 addresses together.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
