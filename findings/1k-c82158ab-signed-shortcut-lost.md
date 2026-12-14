---
id: 1k-c82158ab-signed-shortcut-lost
format: 2
title: 1K token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc82158ab3069e1222a5f14318d13642a8361ae4f'
  name: _1K
  code: verified
  code_url: https://etherscan.io/address/0xc82158ab3069e1222a5f14318d13642a8361ae4f#code
  copies: 1
  upgradeable: 'no'
  admin: none
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell 1K holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: source
checks:
- id: recover
  source: '0xc82158ab3069e1222a5f14318d13642a8361ae4f'
  file: ERC20Permit.sol
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - what
- id: permit
  source: '0xc82158ab3069e1222a5f14318d13642a8361ae4f'
  file: ERC20Permit.sol
  lines:
  - 61
  - 66
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xc82158ab3069e1222a5f14318d13642a8361ae4f'
  file: ERC20.sol
  lines:
  - 132
  - 136
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0xc82158ab3069e1222a5f14318d13642a8361ae4f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0xc82158ab3069e1222a5f14318d13642a8361ae4f'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: owner
  call: '0xc82158ab3069e1222a5f14318d13642a8361ae4f'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'ownership is renounced: nobody can call the owner-only functions'
  for:
  - admin
  - evidence-3
  - what
  - whose
- id: pending-owner
  call: '0xc82158ab3069e1222a5f14318d13642a8361ae4f'
  fn: pendingOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no pending owner can accept ownership
  for:
  - admin
- id: supply
  call: '0xc82158ab3069e1222a5f14318d13642a8361ae4f'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000'
  says: 100,000,000 tokens (18 decimals) exist at the block
  for:
  - evidence-3
  - what
- id: recipient-empty
  call: '0xc82158ab3069e1222a5f14318d13642a8361ae4f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3884873805c9AaD51a131212CfC1e77B967dcBFb'
  is: '0'
  says: the constructor's supply recipient and first owner holds none of the supply
  for:
  - whose
- id: holder-pool
  call: '0xc82158ab3069e1222a5f14318d13642a8361ae4f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000004444c5dc75cB358380D2e3dE08A90'
  is: '93126036082265635290979991'
  says: a contract holds about 93.1 million tokens
  for:
  - whose
- id: holder-eoa-1
  call: '0xc82158ab3069e1222a5f14318d13642a8361ae4f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9B228B4F71B3Bc7e4b478251f218060D7B70Dc25'
  is: '4334129314933756478845159'
  says: an account holds about 4.3 million tokens
  for:
  - whose
- id: holder-eoa-2
  call: '0xc82158ab3069e1222a5f14318d13642a8361ae4f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x680B9C23745C273eaC06648D3E7D760B31Bd1c55'
  is: '1306589054874665099118378'
  says: an account holds about 1.3 million tokens
  for:
  - whose
- id: holder-eoa-3
  call: '0xc82158ab3069e1222a5f14318d13642a8361ae4f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbE201DcB26FD0B97D2216ed064Dc8097D05aFF48'
  is: '1233245449641355688671214'
  says: an account holds about 1.2 million tokens
  for:
  - whose
- id: permit-nonce-1
  call: '0xc82158ab3069e1222a5f14318d13642a8361ae4f'
  fn: nonces(address)(uint256)
  args:
  - '0x000000000004444c5dc75cB358380D2e3dE08A90'
  is: 0
  says: this holder has never used permit
  for:
  - notes
- id: permit-nonce-2
  call: '0xc82158ab3069e1222a5f14318d13642a8361ae4f'
  fn: nonces(address)(uint256)
  args:
  - '0x9B228B4F71B3Bc7e4b478251f218060D7B70Dc25'
  is: 0
  says: this holder has never used permit
  for:
  - notes
- id: permit-nonce-3
  call: '0xc82158ab3069e1222a5f14318d13642a8361ae4f'
  fn: nonces(address)(uint256)
  args:
  - '0x680B9C23745C273eaC06648D3E7D760B31Bd1c55'
  is: 0
  says: this holder has never used permit
  for:
  - notes
- id: permit-nonce-4
  call: '0xc82158ab3069e1222a5f14318d13642a8361ae4f'
  fn: nonces(address)(uint256)
  args:
  - '0xbE201DcB26FD0B97D2216ed064Dc8097D05aFF48'
  is: 0
  says: this holder has never used permit
  for:
  - notes
- id: code-holder-1
  code: '0x9b228b4f71b3bc7e4b478251f218060d7b70dc25'
  is: empty
  says: this holder's account has no code
  for:
  - notes
- id: code-holder-2
  code: '0x680b9c23745c273eac06648d3e7d760b31bd1c55'
  is: empty
  says: this holder's account has no code
  for:
  - notes
- id: code-holder-3
  code: '0xbe201dcb26fd0b97d2216ed064dc8097d05aff48'
  is: empty
  says: this holder's account has no code
  for:
  - notes
- id: code-pool
  code: '0x000000000004444c5dc75cb358380d2e3de08a90'
  is: contract
  says: the largest holder is a contract
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-c82158ab, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 1K token: OpenZeppelin permit recovers only the holder''s ECDSA signature, and approve stays
    open with no signature. Ownership renounced (owner and pendingOwner zero); 100,000,000 supply in circulation;
    a dividend tracker records holders. LOW -> INFORMATIONAL PQ-19, liveness. admin none, from the owner reads.
    The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: ERC20Permit.sol:44-66 confirms live ECDSA-only permit; approve preserves direct allowances. Pinned reads confirm ownership, supply and holders; no duplicate exists."
  claims: "0d97655e65c83181f891f9bd05afae80c76182904531a9dc5cce05fcf4bc56fc"
related: []
---

## What happens

The 1K token sets an allowance when the holder calls approve, or when an ECDSA signature to permit recovers the holder. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working. Its owner is the zero address, and 100,000,000 tokens exist.

## Evidence

- [permit](https://etherscan.io/address/0xc82158ab3069e1222a5f14318d13642a8361ae4f#code) sets the allowance only when ECDSA recovers the holder named in the call.
- [approve](https://etherscan.io/address/0xc82158ab3069e1222a5f14318d13642a8361ae4f#code) sets the caller's own allowance directly, with no signature.
- [The token](https://etherscan.io/address/0xc82158ab3069e1222a5f14318d13642a8361ae4f#readContract) has 100,000,000 tokens in supply and its owner is the zero address.

## Reviewer notes

### Mechanism

The token _1K inherits OpenZeppelin v5 ERC20Permit and does not override permit or approve. permit (ERC20Permit.sol, lines 44-67) checks the deadline, hashes the EIP-712 permit with the holder's next nonce, recovers the signer with ECDSA.recover, which calls ecrecover with all remaining gas (ECDSA.sol line 142), reverts unless the signer equals the owner argument, and sets that owner's allowance. There is no ERC-1271 branch. approve (ERC20.sol, lines 132-136) sets the caller's own allowance with no signature, so a holder whose account takes real code sets the same allowance by a direct call. At block 26,438,999 owner() and pendingOwner() are the zero address (ownership renounced), totalSupply is 100,000,000 tokens, and the constructor's supply recipient holds none. Among its holders, 0x0000...8a90, a contract, holds about 93.1 million and three accounts without code hold about 4.3, 1.3 and 1.2 million; none of these four has used permit (nonces 0).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (ERC20Permit.sol lines 44-67) and the runtime code holds neither isValidSignature selector.
- Ruled out: a failure with nobody migrating: ecrecover is called with all remaining gas, no fixed gas amount; the 2,300 callback gas in the dividend tracker is for paying ETH dividends, not for a recovery.
- Ruled out: implementation code unused on its own: not a proxy, the constructor minted the supply at this address and four holders hold it at the block.
- Ruled out: a second signed path: the source has no other recovery than permit; mint and the fee and dividend settings are owner-only and the owner is the zero address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
