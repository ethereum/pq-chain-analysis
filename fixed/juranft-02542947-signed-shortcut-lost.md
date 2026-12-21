---
id: juranft-02542947-signed-shortcut-lost
format: 2
title: JurassicNFT holders whose accounts take real code lose signed relayed calls
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed relay, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0254294703b01e75e1165f5d763aead76d7d487b'
  name: JuraNFT
  code: verified
  code_url: https://etherscan.io/address/0x0254294703b01e75e1165f5d763aead76d7d487b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb8a40e9bcc8e9bfbcb7f9143e02614a25eb5916b'
value:
  usd: 144
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Tell holders that relayed signed calls stop once their account takes real code; calling the contract directly
  keeps working.
evidence_level: source
checks:
- id: exec-fn
  selector: '0x0254294703b01e75e1165f5d763aead76d7d487b'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the runtime code has the meta-transaction entry point
  for:
  - what
- id: recover
  source: '0x0254294703b01e75e1165f5d763aead76d7d487b'
  file: contracts/JuraNFT.sol
  line: 1916
  has: ecrecover(
  says: verify recovers the signer of the meta-transaction with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x0254294703b01e75e1165f5d763aead76d7d487b'
  file: contracts/JuraNFT.sol
  lines:
  - 1863
  - 1866
  has: verify(userAddress, metaTx, sigR, sigS, sigV),
  says: executeMetaTransaction requires the recovered signer to equal the user named in the call
  for:
  - evidence-1
  - justification
  - what
- id: relay-call
  source: '0x0254294703b01e75e1165f5d763aead76d7d487b'
  file: contracts/JuraNFT.sol
  lines:
  - 1877
  - 1879
  has: abi.encodePacked(functionSignature, userAddress)
  says: the relay calls the contract itself with the user's address appended
  for:
  - what
- id: direct-sender
  source: '0x0254294703b01e75e1165f5d763aead76d7d487b'
  file: contracts/JuraNFT.sol
  lines:
  - 1722
  - 1734
  has: sender = payable(msg.sender);
  says: a direct caller is taken as itself, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-direct
  source: '0x0254294703b01e75e1165f5d763aead76d7d487b'
  file: contracts/JuraNFT.sol
  lines:
  - 811
  - 813
  has: _isApprovedOrOwner(_msgSender(), tokenId),
  says: transferFrom acts for the caller
  for:
  - action
  - evidence-2
  - justification
- id: approve-direct
  source: '0x0254294703b01e75e1165f5d763aead76d7d487b'
  file: contracts/JuraNFT.sol
  line: 785
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll sets the caller's own approval
  for:
  - action
  - evidence-2
- id: no-1271
  bytecode: '0x0254294703b01e75e1165f5d763aead76d7d487b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0254294703b01e75e1165f5d763aead76d7d487b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x0254294703b01e75e1165f5d763aead76d7d487b'
  fn: totalSupply()(uint256)
  is: '123'
  says: '123 tokens exist at this address: it is in use'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-02542947, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: JurassicNFT (verified): relayed meta-transactions are checked by ECDSA only (verify, no ERC-1271);
    open (per-user nonce and nonzero-signer check only, no setter); the same acts work by direct call. totalSupply
    123. PQ-19, INFORMATIONAL. Refuter agreed; no correction by the reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: JurassicNFT (verified): relayed meta-transactions are checked by ECDSA only (verify, no ERC-1271); open (per-user nonce and nonzero-signer check only, no setter); the same acts work by direct call...."
  claims: "2eb4043d60ddf9d22d12cdd30df993538daa67adedc862a4ac9eab3662887bd7"
related: []
---

## What happens

The JurassicNFT collection lets a holder act through a relayer with an ECDSA-signed meta-transaction, or by calling the contract directly. A holder whose account takes real code can no longer use the signed relay; an EIP-7702 delegation keeps working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x0254294703b01e75e1165f5d763aead76d7d487b#code) recovers the signer with ECDSA and requires it to equal the user named; it never asks that account.
- [transferFrom and setApprovalForAll](https://etherscan.io/address/0x0254294703b01e75e1165f5d763aead76d7d487b#code) act for the caller itself when called directly, without a signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 1850-1884) builds a MetaTransaction from the user's stored nonce, calls verify (lines 1906-1923), which requires signer != 0 and signer == ecrecover(EIP-712 digest) (lines 1913-1916), bumps the nonce, then calls address(this) with the user's address appended (lines 1877-1879). _msgSender (line 2056) uses ContextMixin.msgSender (lines 1722-1734): when msg.sender is the contract itself it reads the appended address, else it returns msg.sender. So every function that uses _msgSender (transferFrom, safeTransferFrom, approve, setApprovalForAll, claimPower) can be relayed or called directly. Guards on the signed path at the block: only the per-user nonce and the nonzero-signer check; there is no pause, flag, window or cap, and no setter touches the path, so it is open. The contract is in use: totalSupply is 123 at the block. Under EIP-8151 the recovery returns nothing for an account with real code, so its meta-transactions are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for users with code: neither isValidSignature selector is in the runtime code, and verify (lines 1906-1923) has no such branch.
- Ruled out: a closed or dormant signed path: executeMetaTransaction has no pause, flag or window; only the nonce guards it (lines 1850-1884).
- Ruled out: a rated issue: the signature is checked once by the relay at the time of the call, nobody holds it to act on later, and the call forwards all gas to the recovery (no fixed gas amount).
- Ruled out: a team name for project: the source names only the collection (JurassicNFT, jurassicnft.com), no @author or copyright line, so project is left empty.
- Ruled out: an unused address: totalSupply() is 123 at the block; the dossier lists no copies of this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
