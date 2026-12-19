---
id: dolz-0c1a28f8-signed-shortcut-lost
format: 2
title: Dolz holders whose accounts take real code lose relayed transfers
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed path stops for a holder whose account takes real code; direct calls keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c1a28f8e6943da2050916042d99e35051388ae3'
  name: Dolz
  code: verified
  code_url: https://etherscan.io/address/0x0c1a28f8e6943da2050916042d99e35051388ae3#code
  copies: 2
  family: 334f826670a0a70a2acb2ef5c05e5b05
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that relayed calls stop once their account takes real code; they can still call the token directly.
evidence_level: source
checks:
- id: entry
  source: '0x0c1a28f8e6943da2050916042d99e35051388ae3'
  file: contracts/common/NativeMetaTransaction.sol
  line: 34
  has: function executeMetaTransaction(
  says: the relay entry point is public
  for:
  - evidence-1
  - what
- id: require
  source: '0x0c1a28f8e6943da2050916042d99e35051388ae3'
  file: contracts/common/NativeMetaTransaction.sol
  lines:
  - 47
  - 50
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: the relayed call requires the signature to verify for the named user
  for:
  - evidence-1
- id: ecdsa
  source: '0x0c1a28f8e6943da2050916042d99e35051388ae3'
  file: contracts/common/NativeMetaTransaction.sol
  lines:
  - 97
  - 105
  has: ecrecover(
  says: verify compares the named user with the address ecrecover returns, with no ERC-1271 branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x0c1a28f8e6943da2050916042d99e35051388ae3'
  file: contracts/common/NativeMetaTransaction.sol
  lines:
  - 62
  - 64
  has: abi.encodePacked(functionSignature, userAddress)
  says: the token calls itself with any function data, the user appended
  for:
  - evidence-1
  - what
- id: direct
  source: '0x0c1a28f8e6943da2050916042d99e35051388ae3'
  file: contracts/common/ContextMixin.sol
  line: 17
  has: sender = payable(msg.sender);
  says: for any caller other than the token itself, the acting user is the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x0c1a28f8e6943da2050916042d99e35051388ae3'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 114
  has: address owner = _msgSender();
  says: transfer moves the acting user's own balance
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0c1a28f8, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The Dolz token (on chain ''DolzTest''): its relayed executeMetaTransaction accepts only an ECDSA
    signature from the named user; every token function stays open by direct call: INFORMATIONAL under PQ-19 (was
    LOW). Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction requires verify (NativeMetaTransaction.sol:47-50), a bare ecrecover with no ERC-1271 (97-105); msgSender falls back to msg.sender (ContextMixin.sol:17), so direct calls remain"
  claims: "287b6002c6825a36beb7f27dc8c048abb37cdaec9cc7227697ac7e39e1d991e0"
related: []
---

## What happens

The Dolz token lets a relayer run any of its functions for a holder who signed the call with ECDSA. A holder whose account takes real code can no longer sign such calls; an EIP-7702 delegation keeps working, and the holder can still call the token directly.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x0c1a28f8e6943da2050916042d99e35051388ae3#code) requires the named user to equal the address recovered by ecrecover, then runs the call as that user.
- [transfer](https://etherscan.io/address/0x0c1a28f8e6943da2050916042d99e35051388ae3#code) and the other token functions act for the direct caller when it is not the token itself.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, line 34) builds the message from the user's nonce, the user address and the call data, and requires verify (lines 47-50). verify (lines 97-105) rejects a zero user and compares the user with the address ecrecover returns for the EIP-712 hash; there is no ERC-1271 branch. On a match the nonce goes up and the token calls itself with the user address appended (lines 62-64). msgSender in ContextMixin (lines 6 and 17) reads that appended address when the caller is the token itself, else returns msg.sender, so transfer, approve, transferFrom and burn (ERC20.sol line 114 and the others) are open to the holder's own call. The token is not a proxy and has no upgrade path; on-chain name() is DolzTest, totalSupply is 1e27 and the address holds no ETH or priced tokens.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a user with code: verify has none (lines 97-105).
- Ruled out: a lost act: every relayed call targets the token's own functions, which the holder can call directly (ContextMixin lines 6 and 17, ERC20 transfer line 114).
- Ruled out: a rated issue: the recovery is a plain ecrecover with no fixed gas, and no signature another party holds is checked later; the dossier lists no replays for this code.
- Ruled out: a permit path: the token has no permit function, only the meta-transaction relay.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
