---
id: hyakki-c37ebc27-signed-shortcut-lost
format: 2
title: Hyakki holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc37ebc274978072844b099de45f3885af5370048'
  name: Hyakki
  code: verified
  code_url: https://etherscan.io/address/0xc37ebc274978072844b099de45f3885af5370048#code
  copies: 5
  family: a69053497329b9167b997cc000ca3f42
  upgradeable: 'no'
  admin: '0xaeed6c5a4bf86a6cf1339979d2f132dc3dadb72e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-body
  source: '0xc37ebc274978072844b099de45f3885af5370048'
  file: contracts/ERC451.sol
  lines:
  - 391
  - 419
  has: allowance[recovered][spender_] = value_;
  says: permit is defined here and sets the recovered holder's allowance after the check
  for:
  - what
- id: recover
  source: '0xc37ebc274978072844b099de45f3885af5370048'
  file: contracts/ERC451.sol
  line: 406
  has: address recovered = ecrecover(
  says: permit recovers the signer by calling ecrecover directly
  for:
  - evidence-1
  - what
- id: match
  source: '0xc37ebc274978072844b099de45f3885af5370048'
  file: contracts/ERC451.sol
  line: 417
  has: recovered == address(0) || recovered != owner_
  says: permit reverts unless the recovered address is the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve-fn
  source: '0xc37ebc274978072844b099de45f3885af5370048'
  file: contracts/ERC451.sol
  lines:
  - 281
  - 285
  has: return erc20Approve(spender_, valueOrId_);
  says: approve dispatches a non-NFT value to erc20Approve, the direct way to set an allowance
  for:
  - evidence-2
- id: approve-body
  source: '0xc37ebc274978072844b099de45f3885af5370048'
  file: contracts/ERC451.sol
  lines:
  - 298
  - 301
  has: allowance[msg.sender][spender_] = value_;
  says: erc20Approve sets the caller's own allowance in the same mapping, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-fn
  selector: '0xc37ebc274978072844b099de45f3885af5370048'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit function
  for:
  - notes
- id: approve-sel
  selector: '0xc37ebc274978072844b099de45f3885af5370048'
  fn: approve(address,uint256)
  says: the deployed code has the direct approve
  for:
  - notes
- id: no-1271
  bytecode: '0xc37ebc274978072844b099de45f3885af5370048'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xc37ebc274978072844b099de45f3885af5370048'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: supply
  call: '0xc37ebc274978072844b099de45f3885af5370048'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000'
  says: the full supply of 1,000 tokens (18 decimals) is minted
  for:
  - evidence-3
  - what
- id: trading
  call: '0xc37ebc274978072844b099de45f3885af5370048'
  fn: tradingEnabled()(bool)
  is: true
  says: 'transfers are open at the block: the launch gate is lifted'
  for:
  - evidence-3
  - what
- id: nfts
  call: '0xc37ebc274978072844b099de45f3885af5370048'
  fn: erc721CirculatingSupply()(uint256)
  is: 23
  says: 23 of the token's NFTs circulate at the block
  for:
  - evidence-3
- id: owner-balance
  call: '0xc37ebc274978072844b099de45f3885af5370048'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaeed6c5a4bf86a6cf1339979d2f132dc3dadb72e'
  is: '975552591236355582350'
  says: the owner account holds about 975.55 of the 1,000 tokens
  for:
  - notes
- id: pool-balance
  call: '0xc37ebc274978072844b099de45f3885af5370048'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000004444c5dc75cb358380d2e3de08a90'
  is: 5
  says: the Uniswap v4 PoolManager holds 5 base units of the token
  for:
  - notes
- id: owner-exempt
  call: '0xc37ebc274978072844b099de45f3885af5370048'
  fn: isExempt(address)(bool)
  args:
  - '0xaeed6c5a4bf86a6cf1339979d2f132dc3dadb72e'
  is: true
  says: the owner account is transfer-exempt, kept out of the NFT bookkeeping
  for:
  - notes
- id: pool-exempt
  call: '0xc37ebc274978072844b099de45f3885af5370048'
  fn: isExempt(address)(bool)
  args:
  - '0x000000000004444c5dc75cb358380d2e3de08a90'
  is: true
  says: the Uniswap v4 PoolManager is transfer-exempt too
  for:
  - notes
- id: exempt-clears
  source: '0xc37ebc274978072844b099de45f3885af5370048'
  file: contracts/ERC451.sol
  lines:
  - 626
  - 636
  has: _clearERC721Balance(target_, batchSize_);
  says: exempting an address banks its NFTs first, so an exempt address holds none of the circulating NFTs
  for:
  - notes
- id: owner-code
  code: '0xaeed6c5a4bf86a6cf1339979d2f132dc3dadb72e'
  is: empty
  says: the owner at the block is an account without code
  for:
  - notes
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: under EIP-8151 ecrecover returns the address only when the account's code is empty or a 7702 delegation,
    empty output otherwise
  for:
  - justification
  - what
- id: permit-emits
  source: '0xc37ebc274978072844b099de45f3885af5370048'
  file: contracts/ERC451.sol
  lines:
  - 419
  - 422
  has: emit ERC20Approval(owner_, spender_, value_);
  says: a successful permit emits the ERC20Approval event, so every permit use leaves one of these logs
  for:
  - notes
- id: approve-emits
  source: '0xc37ebc274978072844b099de45f3885af5370048'
  file: contracts/ERC451.sol
  lines:
  - 298
  - 302
  has: emit ERC20Approval(msg.sender, spender_, value_);
  says: the direct approve emits the same ERC20Approval event, one per successful call
  for:
  - notes
- id: approval-logs-4
  logs: '0xc37ebc274978072844b099de45f3885af5370048'
  topic: '0x1f01303a1ce9329d9963e1937c201e23c5543a9e3536e9edead087aec7dc6d83'
  from: 25118030
  to: 25118078
  count: 4
  says: the activity window holds exactly 4 ERC20Approval logs, the one event both permit and approve emit
  for:
  - notes
- id: approve-tx-1
  tx: '0xa517e4be3e0a5f26c05c23ddb7fb76ac39a2361c88f6120def7047d54f3a04ca'
  to: '0xc37ebc274978072844b099de45f3885af5370048'
  ok: true
  says: 'the first ERC20Approval-emitting transaction: to the token, succeeded; the gateway read shows its input
    calls approve (0x095ea7b3)'
  for:
  - notes
- id: approve-tx-2
  tx: '0x97780b2c4c327b4b317e42706fd364b352f94fa09d25670db901dba4d8132354'
  to: '0xc37ebc274978072844b099de45f3885af5370048'
  ok: true
  says: 'the second ERC20Approval-emitting transaction: to the token, succeeded; the gateway read shows its input
    calls approve (0x095ea7b3)'
  for:
  - notes
- id: approve-tx-3
  tx: '0xc4935fb482bf90de0767a90b45865285a5b840bdc6110f75e52741f226812cea'
  to: '0xc37ebc274978072844b099de45f3885af5370048'
  ok: true
  says: 'the third ERC20Approval-emitting transaction: to the token, succeeded; the gateway read shows its input
    calls approve (0x095ea7b3)'
  for:
  - notes
- id: approve-tx-4
  tx: '0xccf7b6bfc55dcb2f4887c177bc135c763579719068d1743cd360cfacabaf9a6b'
  to: '0xc37ebc274978072844b099de45f3885af5370048'
  ok: true
  says: 'the fourth ERC20Approval-emitting transaction: to the token, succeeded; the gateway read shows its input
    calls approve (0x095ea7b3)'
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
- who: r-c37ebc27, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-139, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Hyakki (ERC-451 token, five code copies, holds nothing at the block): permit recovers the holder''s
    ECDSA signature over the EIP-712 domain and sets the recovered holder''s allowance (contracts/ERC451.sol 391-419),
    and approve sets the same allowance with no signature. Kept as a PQ-19 migration notice, INFORMATIONAL: a holder
    whose account takes real code loses only permit, direct approve keeps working, and an EIP-7702 delegation still
    recovers; the address holds nothing and no holder has ever used permit. Fix: tell holders permit stops once
    their account takes real code; direct approve stays. Corrections: I answered the author''s 90-day activity question
    from the row''s own study data (0 transactions calling it in the window), and closed the permit-ever-used question
    with the owner''s XATU index lead: no call with the permit selector 0xd505accf in the token''s whole life and
    no activity after block 25,118,078; the card now backs it with node checks — the activity window holds exactly
    4 ERC20Approval logs (the one event both permit at line 421 and approve at line 301 emit), and each of the 4
    emitting transactions reads back as a direct approve call (0x095ea7b3) from the owner to Permit2, so no successful
    permit ever ran, direct or through the seven transactions that reached the token through another contract. The
    card is confirmed. The earlier refuter had confirmed the signed path live (a fresh-key signed permit succeeds
    at the block, no ERC-1271 path, no proxy) and agreed.'
- who: "reader-139"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 25 checks re-ran ok (eip8151 ref skipped as a written record; the 4 not-traced lines are an auxiliary debug probe no claim rests on); source shows permit and approve both emit ERC20Approval (lines 421, 301), the activity window holds exactly 4 such logs, and all 4 emitting txs read back as direct approve (0x095ea7b3) calls"
  claims: "285ad36b190c3004d026b8931d1db246023a77a80539b873c77772a87998a704"
related: []
---

## What happens

The full supply of 1,000 is minted and transfers are open at the block. permit sets a spender's allowance when ECDSA recovers the holder named in the call. A holder whose account takes real code loses permit and keeps approve, which sets the same allowance; an EIP-7702 delegation still recovers.

## Evidence

- [permit](https://etherscan.io/address/0xc37ebc274978072844b099de45f3885af5370048#code) recovers the signature with ecrecover and reverts unless it matches the holder named in the call.
- [approve](https://etherscan.io/address/0xc37ebc274978072844b099de45f3885af5370048#code) sets the caller's own allowance with no signature.
- [The token](https://etherscan.io/address/0xc37ebc274978072844b099de45f3885af5370048#code) has its full supply of 1,000 minted and transfers open; 23 of its NFTs circulate.

## Reviewer notes

### Mechanism

permit (ERC451.sol lines 391-422) checks the deadline, rejects NFT-sized values and the zero spender, hashes the EIP-712 permit with the holder's next nonce and recovers the signer with plain ecrecover (line 406); it reverts unless the recovered address equals the holder named in the call (line 417), then sets that holder's allowance (line 418). approve (lines 281-288) dispatches a non-NFT value to erc20Approve, which sets allowance[msg.sender][spender] in the same mapping with no signature; the verified source has no other writer of the allowance mapping. Hyakki overrides none of these. Under EIP-8151 the recovery returns empty output when the holder's account holds real code that is not a 7702 delegation indicator, so permit reverts for that holder while approve still works; a delegated account still recovers. At block 26,438,999 the full supply of 1,000 tokens exists, transfers are open, the owner account holds about 975.55 of the 1,000 tokens, and 23 NFTs circulate with holders other than the exempt owner and Uniswap singletons, so third parties hold the token.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with real code: the permit source has no such branch, and neither isValidSignature selector is in the runtime code.
- Ruled out: another signed function left out of this card: the only recovery in the verified source is permit's, on line 406; no other function reads a signature.
- Ruled out: a failure under the change with nobody migrating: the recovery is a plain ecrecover call and nothing gives the precompile a fixed gas amount, and no state guard sits in front of permit.
- Ruled out: an unused copy: the full supply is minted at this address, transfers are open and 23 of its NFTs circulate, so the token is live here.
- Ruled out: the direct path not being equivalent: approve and erc20Approve write the same allowance entry permit writes (the holder to the spender), with no signature and no other condition.
- Ruled out: a stored-key reading: the recovered address is compared with the holder named in the call, not with a stored key, so the notice concerns holders and there is no team key to rotate.
- Ruled out: permit ever used, direct or through another contract: the study's transaction index (XATU, all of mainnet, from the owner) names no call with the permit selector 0xd505accf in the token's whole life and no activity after block 25,118,078; the token's only approval-topic logs are the 4 ERC20Approval events, each traced by its log's txHash to a direct approve call from the owner to Permit2, and every successful permit would have emitted one more — an index lead, with the node checks pinned to the activity window

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
