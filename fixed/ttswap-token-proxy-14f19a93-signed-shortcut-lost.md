---
id: ttswap-token-proxy-14f19a93-signed-shortcut-lost
format: 2
title: TTSwap Token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its own account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x14f19a93a7f171dbf5e08eb3ba84620e2a8da261'
  name: TTSwap_Token_Proxy
  code: verified
  code_url: https://etherscan.io/address/0x9fa89c137c2795fec0ecefb5039a518ee8d4f1a1#code
  proxy_of: '0x9fa89c137c2795fec0ecefb5039a518ee8d4f1a1'
  copies: 2
  family: 293d6de32d06637da63385f31a17d597
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Tell holders whose accounts will take real code to call approve directly instead of signing a permit.
evidence_level: source
checks:
- id: permit-recover
  source: '0x9fa89c137c2795fec0ecefb5039a518ee8d4f1a1'
  file: src/base/ERC20.sol
  line: 141
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: permit accepts a signature only when ecrecover returns the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-allowance
  source: '0x9fa89c137c2795fec0ecefb5039a518ee8d4f1a1'
  file: src/base/ERC20.sol
  line: 143
  has: allowance[recoveredAddress][spender] = value;
  says: permit sets the signing holder's own allowance over its own balance
  for:
  - evidence-1
  - whose
- id: approve
  source: '0x9fa89c137c2795fec0ecefb5039a518ee8d4f1a1'
  file: src/base/ERC20.sol
  lines:
  - 64
  - 65
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: fallback
  source: '0x14f19a93a7f171dbf5e08eb3ba84620e2a8da261'
  file: src/TTSwap_Token_Proxy.sol
  lines:
  - 56
  - 61
  has: let result := delegatecall(gas(), impl, 0, calldatasize(), 0, 0)
  says: the proxy delegates every call it does not define to the stored implementation
  for:
  - evidence-3
  - what
- id: impl-var
  source: '0x14f19a93a7f171dbf5e08eb3ba84620e2a8da261'
  file: src/TTSwap_Token_Proxy.sol
  line: 22
  has: address public implementation;
  says: implementation is the proxy's 7th state variable, storage slot 6
  for:
  - proxy_of
- id: impl-slot
  storage: '0x14f19a93a7f171dbf5e08eb3ba84620e2a8da261'
  slot: '0x6'
  is: '0x9fa89c137c2795fec0ecefb5039a518ee8d4f1a1'
  says: at the block the proxy runs the TTSwap_Token code at 0x9fa8…f1a1, and the implementation is not zero
  for:
  - evidence-3
  - proxy_of
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-14f19a93, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TTSwap Token proxy: permit (solmate) requires the recovered address to be the owner, beside approve
    for the caller; the proxy delegates to the implementation stored in its slot 6, set at the block. Re-rated from
    LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed. The refuter agreed; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == owner (permit-recover); approve sets the caller's allowance (approve); proxy delegates to the set implementation (fallback, impl-slot)"
  claims: "4ea0d0ebdece5986e47806812e3af9d6b0c8ac9a39d67865c4a081af49ebf332"
related: [ttswap-token-proxy-14f19a93-signed-share-grant-lost]
---

## What happens

TTSwap Token lets a holder approve a spender either by an ECDSA-signed permit or by calling approve directly. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x9fa89c137c2795fec0ecefb5039a518ee8d4f1a1#code) sets an allowance only when ecrecover returns the owner named in the call.
- [approve](https://etherscan.io/address/0x9fa89c137c2795fec0ecefb5039a518ee8d4f1a1#code) sets the caller's own allowance and takes no signature.
- The [token](https://etherscan.io/address/0x14f19a93a7f171dbf5e08eb3ba84620e2a8da261#code) forwards every other call to that code.

## Reviewer notes

### Mechanism

The address is TTSwap_Token_Proxy: its fallback delegatecalls the address in storage slot 6 (`implementation`, the 7th state variable) and reverts if it is zero (freezeToken, a token manager's call, zeroes it; upgrade, a token admin's call while upgradeable is set, replaces it). Slot 6 holds the TTSwap_Token code at 0x9fa8…f1a1. Its permit is solmate's: deadline check, ecrecover of the EIP-712 Permit digest with nonces[owner]++, require recovered != 0 and == owner, then allowance[owner][spender] = value. No pause or other guard on the path. approve sets allowance[msg.sender][spender] with no signature, so a holder with real code keeps the same act by a direct call. TTSwap_Token overrides neither permit nor approve.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path in permit: none (ERC20 lines 108-147); a holder with real code gets no fallback.
- Ruled out: permitShare: a token admin's ECDSA signature lets the caller take a share (TTSwap_Token lines 633-654); the admin keeps addShare as a direct call and a DAO admin can replace token admins (setTokenAdmin). It concerns admins, not holders, and is not this card.
- Ruled out: permit calls in the currency library: they call other tokens' permit or Permit2; this contract recovers nothing there.
- Ruled out: a gas budget fixed in the code: permit calls ecrecover with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
