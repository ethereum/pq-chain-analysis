---
id: teatoken-e4a6f3a1-signed-shortcut-lost
format: 2
title: TEA permit and signed delegation stop for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until a holder moves its own account to real code, and then approve and delegate still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe4a6f3a166bb0c88b10fa2febd142d45233df98c'
  name: TeaToken
  project: teafi
  code: verified
  code_url: https://etherscan.io/address/0xe4a6f3a166bb0c88b10fa2febd142d45233df98c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4722a337b03f5252ab3c53b5c5399f489e467896'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell TEA holders that approve and delegate keep working by direct call when an account takes real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0xe4a6f3a166bb0c88b10fa2febd142d45233df98c'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 61
  - 63
  has: address signer = ECDSA.recover(hash, v, r, s); if (signer != owner) { revert ERC2612InvalidSigner(signer,
    owner);
  says: permit recovers the signer with ECDSA and reverts unless it equals the owner named in the call
  for:
  - evidence-1
  - what
- id: ecrecover-builtin
  source: '0xe4a6f3a166bb0c88b10fa2febd142d45233df98c'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the compiler's ecrecover precompile call, which forwards all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: delegatebysig-recover
  source: '0xe4a6f3a166bb0c88b10fa2febd142d45233df98c'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 153
  - 160
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA and delegates that signer's voting weight
  for:
  - evidence-1
  - what
- id: delegate-direct
  source: '0xe4a6f3a166bb0c88b10fa2febd142d45233df98c'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 134
  - 136
  has: function delegate(address delegatee) public virtual { address account = _msgSender(); _delegate(account,
    delegatee);
  says: delegate sets the caller's own delegation without any signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-direct
  source: '0xe4a6f3a166bb0c88b10fa2febd142d45233df98c'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 132
  - 135
  has: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender();
    _approve(owner, spender, value);
  says: approve sets the caller's own allowance without any signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint-owner
  source: '0xe4a6f3a166bb0c88b10fa2febd142d45233df98c'
  file: contracts/synths/TeaToken.sol
  line: 42
  has: function mint(address recipient, uint256 amount) external onlyOwner {
  says: mint is restricted to the owner
  for:
  - evidence-3
- id: supply-zero
  call: '0xe4a6f3a166bb0c88b10fa2febd142d45233df98c'
  fn: totalSupply()(uint256)
  is: 0
  says: the token has no supply and no holder balances at the block
  for:
  - evidence-3
  - what
- id: owner-safe
  call: '0xe4a6f3a166bb0c88b10fa2febd142d45233df98c'
  fn: owner()(address)
  is: '0x4722a337b03f5252ab3c53b5c5399f489e467896'
  says: the owner that can call mint is 0x4722a337b03f5252ab3c53b5c5399f489e467896
  for:
  - what
- id: safe-threshold
  call: '0x4722a337b03f5252ab3c53b5c5399f489e467896'
  fn: getThreshold()(uint256)
  is: 3
  says: the owner is a multisig with a threshold of 3
  for:
  - what
- id: safe-owners
  call: '0x4722a337b03f5252ab3c53b5c5399f489e467896'
  fn: getOwners()(address[])
  is:
  - '0x74643ea165f3bD9C5A77A09534f3D6B7a82C43bf'
  - '0x7dD9DfF1367bcC22220a37f89e1979276C5f9F5E'
  - '0xB2e33024908C78B6c37FD0116409693eE60c9C84'
  - '0x93F5599B5f9B61E75Df7858E736adecE91C8C16B'
  - '0xAd0FE890C4fdebD5bC867Fd5eE5C9C3a0B70fCe9'
  - '0x32959364d5CCEa5a0cbFe6767F198D70df44e5CC'
  says: the owner multisig has six signers set, so it can act
  for:
  - what
- id: safe-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4722a337b03f5252ab3c53b5c5399f489e467896'
  is: 365508861141870
  says: the owner multisig holds ETH to pay gas
  for:
  - what
- id: forwarder-set
  call: '0xe4a6f3a166bb0c88b10fa2febd142d45233df98c'
  fn: trustedForwarder()(address)
  is: '0x735023ec9a51eb41c9e298fa74bed454d581a471'
  says: a trusted forwarder is set for relayed calls
  for:
  - notes
- id: name-teafi
  call: '0xe4a6f3a166bb0c88b10fa2febd142d45233df98c'
  fn: name()(string)
  is: Tea-Fi Token
  says: the chain names the token Tea-Fi, the team's brand
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0xe4a6f3a1, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-123, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The TEA token (Tea-Fi): its two signed shortcuts, permit and delegateBySig, recover with the
    precompile ecrecover and stop for a holder whose account takes real code (an EIP-7702 delegation keeps them),
    while approve and delegate stay open by direct call; neither ERC-1271 selector is in the 8,670-byte code and
    both signed entries are open, with no pause. PQ-19 (signed-shortcut-lost) re-rated LOW to INFORMATIONAL as a
    migration notice. The token is dormant and not closed: total supply is 0 at the block (only the 0-amount mint
    at deployment) with no call in 90 days, but mint is owner-only and the owner is a live 3-of-6 Safe that holds
    ETH, so the paths can come back into use. project teafi rests on the on-chain name and the team''s trusted forwarder;
    the forwarder''s own relay verification is other code and was not reviewed, so a relayed-call row may belong
    to that address. Author and refuter agree; no correction was needed.'
- who: "reader-123"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every re-run check in brief.md passes and the cited lines match source: permit and delegateBySig recover via the ecrecover precompile while approve and delegate need no signature."
  claims: "97761110c3633c15e0e144e8badf00b5f96f285559be6540d89c7696a515ed01"
related: []
---

## What happens

A holder can set an allowance or delegate voting weight by signature or by a direct call. The signed paths stop for an account that takes real code; an EIP-7702 delegation keeps them, and the direct calls still work. The token has no supply at the block; its live Safe owner can mint supply.

## Evidence

- [permit and delegateBySig](https://etherscan.io/address/0xe4a6f3a166bb0c88b10fa2febd142d45233df98c#code) recover the signer with the precompile; permit requires it to match the named owner.
- [approve and delegate](https://etherscan.io/address/0xe4a6f3a166bb0c88b10fa2febd142d45233df98c#code) do the same acts for the caller without any signature.
- [The token](https://etherscan.io/address/0xe4a6f3a166bb0c88b10fa2febd142d45233df98c) has zero total supply at the block and mint is owner-only.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 44-67) hashes the permit struct, recovers the signer with ECDSA.recover and requires it to equal the owner named in the call, then sets the allowance. delegateBySig (Votes.sol, lines 142-161) recovers the signer with ECDSA and, after checking the per-signer nonce, delegates that signer's voting weight. Both recoveries are the compiler's ecrecover precompile call (ECDSA.sol, line 142), which forwards all remaining gas, so a fixed-3,000-gas failure does not apply; under EIP-8151 the precompile recovers nothing when the signer's account holds real code (an EIP-7702 delegation still recovers), so a holder whose account takes real code can no longer use either signed path. approve (ERC20.sol, lines 132-135) and delegate (Votes.sol, lines 134-137) do the same acts for the caller, without a signature. The token also credits a call from its trusted forwarder (read on chain) to the appended address (ERC2771Context.sol, lines 55-63); how that forwarder checks the relay request is other code. The token held nothing and had no supply at the block; mint is owner-only and the owner is a Safe, so supply can appear.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for signers whose accounts have code: permit and delegateBySig call only ECDSA.recover and then compare with or act for the recovered address; no isValidSignature on either path.
- Ruled out: A fixed gas stipend: the recovery is the compiler's ecrecover builtin, which forwards all remaining gas, so the fixed-gas failure does not apply.
- Ruled out: Dormancy closing the row: totalSupply() is 0 at the block, the explorer shows no token transfer since the zero-amount mint at deployment, and the row's own count is 0 transactions in 90 days; filed anyway because mint is owner-only and the live owner keeps the paths reachable.
- Ruled out: The trusted forwarder replacing the signed path: calls through it are credited to the appended address, but its own check of the relay request is not this contract's code and was not reviewed here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
