---
id: wethgateway-bf3e3e6c-signed-shortcut-lost
format: 2
title: Callers whose accounts take real code lose the bWETH gateway's permit burn
status: confirmed
severity: INFORMATIONAL
justification: A caller loses only the signed burn, and only by moving that caller's own account to real code; the
  direct burn stays.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbf3e3e6c558102f52057b87d385e03ea064c904b'
  name: WETHGateway
  code: verified
  code_url: https://etherscan.io/address/0xbf3e3e6c558102f52057b87d385e03ea064c904b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell users that burnWithPermit stops once their account takes real code; approve the gateway and burn keeps
  working.
evidence_level: source
checks:
- id: mint-body
  source: '0xbf3e3e6c558102f52057b87d385e03ea064c904b'
  file: WETHGateway.sol
  lines:
  - 1742
  - 1744
  has: 'IWETH(weth).deposit{value: msg.value}(); credit = BToken(bweth).mint(_to, msg.value);'
  says: the gateway's mint wraps the sent ETH into WETH and mints the bWETH token for the caller
  for:
  - what
- id: burn-allowance
  source: '0xbf3e3e6c558102f52057b87d385e03ea064c904b'
  file: WETHGateway.sol
  line: 1752
  has: IERC20(bweth).safeTransferFrom(msg.sender, address(this), _credit);
  says: the direct burn moves the caller's bWETH to the gateway by allowance, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-call
  source: '0xbf3e3e6c558102f52057b87d385e03ea064c904b'
  file: WETHGateway.sol
  line: 1769
  has: BToken(bweth).permit(msg.sender, address(this), _approve, _deadline, _v, _r, _s);
  says: burnWithPermit asks the bWETH token to accept the caller's permit, the caller as owner, before it burns
  for:
  - evidence-1
  - what
- id: token-recover
  source: '0x74cac868f2254f1a6b7ca951f0d86eac4a65c132'
  file: BToken.sol
  line: 1475
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: the token's permit recovers the signature with ECDSA alone
  for:
  - evidence-2
  - justification
  - what
- id: token-owner
  source: '0x74cac868f2254f1a6b7ca951f0d86eac4a65c132'
  file: BToken.sol
  line: 1476
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the token accepts the permit only when the recovery gives the owner named in the call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: token-approve
  source: '0x74cac868f2254f1a6b7ca951f0d86eac4a65c132'
  file: BToken.sol
  line: 1203
  has: function approve(address spender, uint256 amount) public virtual override returns (bool)
  says: the token has a direct approve, so the allowance the burn needs can be set without a signature
  for:
  - notes
- id: no-1271
  bytecode: '0x74cac868f2254f1a6b7ca951f0d86eac4a65c132'
  has: 1626ba7e
  absent: true
  says: the token's code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - what
- id: no-1271-legacy
  bytecode: '0x74cac868f2254f1a6b7ca951f0d86eac4a65c132'
  has: 20c13b0b
  absent: true
  says: the token's code holds no legacy isValidSignature selector
  for:
  - notes
- id: call-bweth
  call: '0xbf3e3e6c558102f52057b87d385e03ea064c904b'
  fn: bweth()(address)
  is: '0x74cac868f2254f1a6b7ca951f0d86eac4a65c132'
  says: the token whose permit the gateway's signed burn asks for
  for:
  - what
- id: supply
  call: '0x74cac868f2254f1a6b7ca951f0d86eac4a65c132'
  fn: totalSupply()(uint256)
  is: 36417549372246515552
  says: the bWETH token has live supply at the block, so holders rely on the wrap and unwrap paths
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bf3e3e6c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Beta WETHGateway: its burnWithPermit hands the EIP-2612 signature to the bWETH token it calls, whose
    permit recovers with ECDSA only and requires the signer to equal the owner passed in (BToken.sol 1475-1476,
    no ERC-1271 selectors in its code), while approve + burn stays signatureless; the gateway holds 0 ETH and 0
    bWETH at block 26438999. INFORMATIONAL PQ-19 migration notice (fix: approve + burn directly, or keep an EIP-7702
    delegation). The earlier bulk removal (no ecrecover in this address''s code) misread where the check runs: the
    recovery sits in the token, not the gateway. project left empty: no verified source line names the team and
    the team''s GitBook returns 403 to the ref check, and the family''s filed BToken card names no project either.
    No corrections: the refuter re-ran 14 checks and agreed.'
- who: "reader-102"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: burnWithPermit passes msg.sender as the permit owner to the bWETH token, whose recovery is ECDSA-only (BToken.sol 1475-1476, no ERC-1271 selector in its code) with all gas forwarded, while the approve + burn direct path stays signatureless; the gateway is not a proxy and holds 0 ETH and 0 bWETH. The card correctly locates the signed check in the token the gateway calls, correcting the bulk removal that read only the gateway's own code."
  claims: "5b4caef476b58dff664b1a188c213ce339fa1e110f058118364da2af6ec1193a"
related: []
---

## What happens

The gateway wraps ETH into the bWETH deposit token and burns it back, by a direct call or a permit-signed burn. The token refuses a permit whose signature does not recover, by ECDSA, to the owner named in the call; callers whose accounts take real code lose the signed burn; the direct call stays.

## Evidence

- [burnWithPermit](https://etherscan.io/address/0xbf3e3e6c558102f52057b87d385e03ea064c904b#code) asks the bWETH token for the caller's permit, then burns; burn alone moves the caller's tokens by allowance.
- [The token's permit](https://etherscan.io/address/0x74cac868f2254f1a6b7ca951f0d86eac4a65c132#code) recovers the signature with ECDSA and requires it to name the owner; no ERC-1271 path stands beside it.

## Reviewer notes

### Mechanism

burnWithPermit (WETHGateway.sol, line 1760) calls BToken(bweth).permit(msg.sender, address(this), ...) on line 1769, so the caller is the permit's owner and the gateway its spender. The token's permit (BToken.sol, line 1460) builds the EIP-712 digest over the caller's nonce and recovers the signature on line 1475 with ECDSA.recover, which reaches the precompile through the compiler's ecrecover (BToken.sol, line 503) and forwards all its gas; line 1476 requires the recovered address to equal the owner named in the call, and no ERC-1271 branch exists. Under EIP-8151 the precompile returns no address when the owner's account holds real code, so the permit reverts and burnWithPermit reverts with it before any state changes; an EIP-7702 delegation still recovers. The direct path needs no signature: the caller approves the gateway on the token (BToken.sol, line 1203) and calls burn (WETHGateway.sol, line 1751), which moves the caller's tokens by allowance. The gateway is not a proxy and has no admin; its bweth and weth addresses are immutables.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The earlier removal read only this address's code and found no recovery in it; the recovery sits in the bWETH token the gateway calls (0x74cac868f2254f1a6b7ca951f0d86eac4a65c132), read at that address's verified source.
- Ruled out: An ERC-1271 path beside the token's ECDSA check: neither the final nor the legacy isValidSignature selector is in the token's code.
- Ruled out: A second signed path on the gateway: only burnWithPermit takes a signature; mint takes only ETH and burn only an allowance.
- Ruled out: A later re-check of a held signature (the rated shape): the permit is checked in the same call that uses it, permit then burn in one transaction.
- Ruled out: A fixed gas amount or a failing real transaction: the token recovers with the compiler's ecrecover, which forwards all gas, and the dossier lists no replay of any transaction of this address.
- Ruled out: An upgrade path that could change this: the gateway is not a proxy and has no admin; its bweth and weth addresses are immutable.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
