---
id: lavatoken-aaca3665-signed-shortcut-lost
format: 2
title: LAVA holders whose accounts take real code lose signed relayed transfers
status: confirmed
severity: INFORMATIONAL
justification: Only signed packets stop for a holder whose account takes real code; direct transfer and approve
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaaca36650c3790b9c53a9b88198c973b10a39892'
  name: LavaToken
  code: verified
  code_url: https://etherscan.io/address/0xaaca36650c3790b9c53a9b88198c973b10a39892#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to send LAVA by direct transfer or approve once their accounts take real code; their signed
  packets stop working.
evidence_level: source
checks:
- id: ecdsa
  source: '0xaaca36650c3790b9c53a9b88198c973b10a39892'
  file: LavaToken.sol
  line: 104
  has: return ecrecover(hash, v, r, s);
  says: the packet signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0xaaca36650c3790b9c53a9b88198c973b10a39892'
  file: LavaToken.sol
  line: 350
  has: require(from == recoveredSignatureSigner);
  says: the recovered address must equal the packet's from
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relayed-transfer
  source: '0xaaca36650c3790b9c53a9b88198c973b10a39892'
  file: LavaToken.sol
  lines:
  - 396
  - 399
  has: require(transferFrom( from, to,  tokens));
  says: a signed transfer packet moves the holder's tokens after the signature check
  for:
  - what
- id: transfer
  source: '0xaaca36650c3790b9c53a9b88198c973b10a39892'
  file: LavaToken.sol
  lines:
  - 281
  - 284
  has: balances[msg.sender] = balances[msg.sender].sub(tokens);
  says: transfer moves the caller's own balance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  source: '0xaaca36650c3790b9c53a9b88198c973b10a39892'
  file: LavaToken.sol
  lines:
  - 273
  - 275
  has: allowance[msg.sender][spender] = tokens;
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: unwrap
  source: '0xaaca36650c3790b9c53a9b88198c973b10a39892'
  file: LavaToken.sol
  lines:
  - 239
  - 249
  has: require( ERC20Interface( masterToken ).transfer( from, amount) );
  says: unmutateTokens returns 0xBTC to the caller with no signature
  for:
  - what
- id: master
  call: '0xaaca36650c3790b9c53a9b88198c973b10a39892'
  fn: masterToken()(address)
  is: '0xB6eD7644C69416d67B522e20bC294A9a9B405B31'
  says: LAVA wraps this token
  for:
  - what
- id: master-symbol
  call: '0xb6ed7644c69416d67b522e20bc294a9a9b405b31'
  fn: symbol()(string)
  is: 0xBTC
  says: the wrapped token is 0xBTC
  for:
  - what
- id: supply
  call: '0xaaca36650c3790b9c53a9b88198c973b10a39892'
  fn: totalSupply()(uint256)
  is: '0'
  says: no LAVA is in circulation at the block
  for:
  - what
- id: held-0xbtc
  call: '0xb6ed7644c69416d67b522e20bc294a9a9b405b31'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaaca36650c3790b9c53a9b88198c973b10a39892'
  is: '0'
  says: the contract holds no 0xBTC at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-aaca3665, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: ECDSA-only signed path beside a direct call, a migration notice, INFORMATIONAL
    (was LOW).'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "d68f0c2b65da5e4126fa03c92a23ae9527aaa2c038312ca45a34ab48365e69da"
related: []
---

## What happens

LAVA wraps 0xBTC one to one and lets a relayer move a holder's tokens with a packet the holder signs with ECDSA. A holder whose account takes real code loses that signed path; an EIP-7702 delegation keeps working. Direct transfer, approve and unwrap stay open. At the block no LAVA is in circulation.

## Evidence

- [The signed path](https://etherscan.io/address/0xaaca36650c3790b9c53a9b88198c973b10a39892#code) requires the ECDSA-recovered address to equal the packet's from.
- [transfer and approve](https://etherscan.io/address/0xaaca36650c3790b9c53a9b88198c973b10a39892#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

approveTokensWithSignature, transferTokensWithSignature and approveAndCallWithSignature hash a LavaPacket (EIP-712) and call _tokenApprovalWithSignature, which checks the relay authority (lines 340-342), recovers the signer with ecrecover (line 104, all gas forwarded) and requires it to equal from (line 350), then checks wallet (353), expiry (356) and that the packet is unburned (358-360), pays the relayer reward and sets allowance[from][to]. transferTokensWithSignature then calls transferFrom (line 399). Under EIP-8151 the recovery returns nothing for a from with real code, so line 350 fails. burnSignature (lines 440-460) also needs the recovery, so such a holder cannot burn an old packet, but that packet also cannot be used. transfer (281-287), approve (273-278) and unmutateTokens (239-252) act for msg.sender with no signature. At block 26,438,999 totalSupply is 0 and the contract holds 0 0xBTC and 0 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the source has no isValidSignature and no code-size branch on from (only on relayAuthority, lines 340-342).
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all gas (line 104); nothing breaks with nobody migrating.
- Ruled out: a signature another party relies on later: a packet is checked once when submitted, and the holder can already move the tokens away by transfer, so it is a notice, not a rated finding.
- Ruled out: proxy or upgrade: no EIP-1967 implementation, not a proxy, no owner; the code cannot change, which does not matter for a notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
