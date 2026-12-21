---
id: erc20snapshotrebase-c3ac4363-signed-shortcut-lost
format: 2
title: rstETH holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-12-20
block: 26670000
contract:
  address: "0xc3ac43635d7aa9bf361094656c85de3311be9a2c"
  name: "ERC20SnapshotRebase"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc3ac43635d7aa9bf361094656c85de3311be9a2c#code
  proxy_of: "0xb15e283beb73616452e7f0d26c97ffa64799547f"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xfba04c4c0d1e46297aea66917639fcb317a572ab"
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
checks:
- id: recover
  source: '0xb15e283beb73616452e7f0d26c97ffa64799547f'
  file: ERC20PermitUpgradeable.sol
  lines:
  - 66
  - 69
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the holder
  for:
  - what
  - evidence-1
  - justification
  - action
- id: approve
  source: '0xb15e283beb73616452e7f0d26c97ffa64799547f'
  file: ERC20Upgradeable.sol
  lines:
  - 155
  - 159
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve sets the caller's own allowance without a signature
  for:
  - what
  - evidence-2
  - justification
  - action
- id: no-1271
  bytecode: '0xb15e283beb73616452e7f0d26c97ffa64799547f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
  - evidence-1
- id: symbol
  call: '0xc3ac43635d7aa9bf361094656c85de3311be9a2c'
  fn: symbol()(string)
  is: rstETH
  says: the token's symbol is rstETH
  for:
  - what
- id: supply
  call: '0xc3ac43635d7aa9bf361094656c85de3311be9a2c'
  fn: totalSupply()(uint256)
  is: '17118713992667676864'
  says: the token has a supply of about 17.1 rstETH at this address
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a293f3-5c06-7523-8329-e2a27c6ce9c7, DeepSeek"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and reverts unless it equals the holder, approve sets the caller's own allowance, and no ERC-1271 selector exists; the signed path is live and the direct call stays open, matching PQ-19."
  claims: "a657016fe6a8077e1b5379215e57c6ff4872bcd315fbe7487a592f31ceff49a3"
related: []
---

## What happens

The rstETH token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xb15e283beb73616452e7f0d26c97ffa64799547f#code) recovers the signer with ECDSA and reverts unless it equals the holder; nothing asks the holder's account.
- [approve](https://etherscan.io/address/0xb15e283beb73616452e7f0d26c97ffa64799547f#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The proxy runs ERC20SnapshotRebase, whose permit is OpenZeppelin's ERC20PermitUpgradeable (lines 49-71): it builds the EIP-712 digest, recovers with ECDSA.recover and reverts ERC2612InvalidSigner when the result is not the owner. Under EIP-8151 the recovery returns nothing for an account with real code, so permit reverts for that holder; approve (ERC20Upgradeable lines 155-159) keeps the same act open. The code has no ERC-1271 path. The census's removed row for this code family gave no reason; this address is judged on its own code.

### Checks

- eth_getCode at block 26,670,000: 708 bytes
- EIP-1967 implementation slot at block 26,670,000: 0xb15e283beb73616452e7f0d26c97ffa64799547f
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,670,000: 0xfba04c4c0d1e46297aea66917639fcb317a572ab
- the verified source of 0xb15e283beb73616452e7f0d26c97ffa64799547f can upgrade: _authorizeUpgrade in BaseERC20 does not always revert
- Sourcify/Blockscout/Routescan for 0xc3ac43635d7aa9bf361094656c85de3311be9a2c: verified, name ERC1967Proxy
- Sourcify/Blockscout/Routescan for 0xb15e283beb73616452e7f0d26c97ffa64799547f: verified, name ERC20SnapshotRebase
- value at block 26,670,000: 0.00 ETH + 0 priced tokens = $0
- the implementation's code holds the shifted ERC2612InvalidSigner selector (0x25c00723) and no ERC-1271 selector; its other staticcalls ask proxiableUUID, decimals and 0x5b1dac60, none of them the holder.

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26670000; found by the census's removed-family check (#4094).
- 2026-12-21: confirmed in #4103: every fact and check re-run at block 26,670,000; the ERC-1271 check now tests the selector 0x1626ba7e (in either form). The amended EIP-8151 covers it (the holder's own account vouches, and approve stays open), so it waits for the sweep.
