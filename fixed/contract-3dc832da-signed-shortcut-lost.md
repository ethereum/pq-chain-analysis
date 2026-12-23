---
id: contract-3dc832da-signed-shortcut-lost
format: 2
title: Identity wallet's signed relayed calls stop once its key takes real code
status: candidate
severity: INFORMATIONAL
justification: Signed relayed calls stop when the key's account takes real code; the key still acts by calling the
  wallet directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3dc832dac6cde78f1597a05db10ffb2761dc0848'
  code: bytecode
  code_url: https://etherscan.io/address/0x3dc832dac6cde78f1597a05db10ffb2761dc0848#code
  copies: 4
  family: 712aa88a1874fc203ef72bea2f77208d
value:
  usd: 900
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Send transactions with executeBySender from the key's own address instead of relayed signed calls after
  that account takes real code.
evidence_level: source
checks:
- id: proxy
  bytecode: '0x3dc832dac6cde78f1597a05db10ffb2761dc0848'
  has: 7390012067c3254af79e19d3c08e6c28ae5af8daec
  says: the code holds the Identity address as a constant
  for:
  - what
- id: delegatecall
  bytecode: '0x3dc832dac6cde78f1597a05db10ffb2761dc0848'
  has: 846127105a03f4
  says: it forwards every call to that address with delegatecall
  for:
  - notes
- id: recover
  source: '0x90012067c3254af79e19d3c08e6c28ae5af8daec'
  file: Identity.sol
  line: 218
  has: address signer = SignatureValidator.recoverAddr(hash, signatures[i]);
  says: execute recovers the signer of each transaction
  for:
  - evidence-1
  - justification
  - what
- id: priv-check
  source: '0x90012067c3254af79e19d3c08e6c28ae5af8daec'
  file: Identity.sol
  line: 220
  has: require(privileges[signer] == true, 'INSUFFICIENT_PRIVILEGE_TRANSACTION');
  says: the recovered address must hold the privilege
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0x90012067c3254af79e19d3c08e6c28ae5af8daec'
  file: Identity.sol
  lines:
  - 272
  - 273
  has: if (privileges[SignatureValidator.recoverAddrBytes(hash, signature)]) {
  says: the wallet's own ERC-1271 answer rests on an ECDSA recovery
  for:
  - what
- id: by-sender
  source: '0x90012067c3254af79e19d3c08e6c28ae5af8daec'
  file: Identity.sol
  lines:
  - 236
  - 239
  has: require(privileges[msg.sender] == true || msg.sender == address(this), 'INSUFFICIENT_PRIVILEGE_SENDER');
  says: executeBySender runs calls for a privileged sender without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sel-by-sender
  selector: '0x90012067c3254af79e19d3c08e6c28ae5af8daec'
  fn: executeBySender((address,uint256,address,uint256,address,uint256,bytes)[])
  says: executeBySender is in the deployed code
  for:
  - action
  - justification
  - what
- id: priv-key
  call: '0x3dc832dac6cde78f1597a05db10ffb2761dc0848'
  fn: privileges(address)(bool)
  args:
  - '0xdbe373f12b47d1d1b301050899c1574985481a00'
  is: true
  says: the key recovered in its transactions holds the privilege
  for:
  - whose
- id: key-code
  code: '0xdbe373f12b47d1d1b301050899c1574985481a00'
  is: empty
  says: that key has no code at the block
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3dc832dac6cde78f1597a05db10ffb2761dc0848'
  is: 900000100
  says: the wallet holds 900 USDC
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3dc832da, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: AdEx/Ambire Identity wallet: a thin forwarder that delegatecalls into the verified Identity contract.
    execute recovers an ECDSA signature (Identity.sol:218) and requires the signer''s privilege, with no ERC-1271
    or code-size branch; executeBySender (236-239) runs the same calls for a privileged sender with no signature.
    Moved rotate-signer-before-migrating LOW -> signed-shortcut-lost INFORMATIONAL PQ-19, liveness (as for 0xb7d3f81e
    in this lane). The privileged key 0xdbe3…1a00 has no code. Holds 900 USDC and no ETH. Candidate: other privileged
    addresses need LogPrivilegeChanged logs. The refuter agreed.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute recovers an ECDSA signer and requires privileges (Identity.sol:218-220) while executeBySender (236-239) stays; forwarder, privileged key and 900 USDC all confirmed at the block"
  claims: "3cfa4f15bf7504c5f866ac79444f56e839cc5286094742a3bd9084b153954a8d"
related: []
---

## What happens

This wallet holds 900 USDC and runs relayed calls signed with ECDSA by a key it trusts. Once that key's account takes real code, its signed calls and signature checks fail; an EIP-7702 delegation keeps working. The key can still call the wallet directly.

## Evidence

- [execute](https://etherscan.io/address/0x90012067c3254af79e19d3c08e6c28ae5af8daec#code) recovers each signature with ECDSA and requires a trusted key; executeBySender takes the same calls from a trusted sender.

## Reviewer notes

### Mechanism

This address is a 117-byte forwarder that delegatecalls every call to the fixed address 0x90012067c3254af79e19d3c08e6c28ae5af8daec (verified Identity). execute hashes each transaction, recovers the signer with ecrecover (SignatureValidator.recoverAddr, line 88; execute line 218) and requires privileges[signer] (line 220), then pays the fee token to the relayer (line 232). executeBySender (lines 236-239) runs the same calls when msg.sender holds the privilege. isValidSignature (lines 272-273) answers ERC-1271 for this wallet only when an ECDSA recovery returns a privileged key. At the block, 0xdbe373f12b47d1d1b301050899c1574985481a00 holds the privilege and has no code; the wallet's nonce is 1 and it holds 900 USDC and no ETH. setAddrPrivilege (lines 183-186) can be reached by the wallet calling itself, so the key holder can also add another key.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: An ERC-1271 path for a key with code in execute: there is none, it compares the ecrecover result with the privilege map (lines 218-220).
- Ruled out: Funds locked: executeBySender still moves every asset for a privileged sender whose account has real code, since it checks msg.sender only (line 239).
- Ruled out: The empty-signature mode returns the zero address; privileges(0x0) is false at the block.

### Questions

- Which other addresses hold privileges on this wallet: only LogPrivilegeChanged logs show that; the one key read here is the only signer recovered in its known transactions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
