---
id: ara-d4c059dd-signed-shortcut-lost
format: 2
title: Holders lose the gasless relay if their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing is locked or taken; the mint sale closed in 2022 and direct calls keep working without the
  relay.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd4c059dd9fa1d08e8bf4483fc4f3ad44d17c5c3e'
  name: ARA
  project: aperacingacademy
  code: verified
  code_url: https://etherscan.io/address/0xd4c059dd9fa1d08e8bf4483fc4f3ad44d17c5c3e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x31bdbb9de82b5569cbf829cc0c66f644f74928ed'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve or transfer by direct call before moving their accounts to real code.
evidence_level: source
checks:
- id: relay
  source: '0xd4c059dd9fa1d08e8bf4483fc4f3ad44d17c5c3e'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 39
  has: require(verify(userAddress, metaTx, sigR, sigS, sigV), "Signer and signature do not match");
  says: the relayed call reverts unless the signature matches the holder named in the call
  for:
  - what
- id: recall
  source: '0xd4c059dd9fa1d08e8bf4483fc4f3ad44d17c5c3e'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 47
  has: address(this).call(abi.encodePacked(functionSignature, userAddress));
  says: the relay re-calls the contract with the holder appended, so the inner sender is the holder
  for:
  - what
- id: sig
  source: '0xd4c059dd9fa1d08e8bf4483fc4f3ad44d17c5c3e'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 72
  has: return signer == ecrecover(toTypedMessageHash(hashMetaTransaction(metaTx)), sigV, sigR, sigS);
  says: each signature is recovered with ecrecover and compared with the holder address
  for:
  - evidence-1
  - what
- id: sender
  source: '0xd4c059dd9fa1d08e8bf4483fc4f3ad44d17c5c3e'
  file: contracts/common/meta-transactions/ContextMixin.sol
  lines:
  - 7
  - 15
  has: sender = payable(msg.sender);
  says: outside the relay the sender is the caller itself, so a direct call acts for the holder
  for:
  - what
- id: direct
  source: '0xd4c059dd9fa1d08e8bf4483fc4f3ad44d17c5c3e'
  file: contracts/ERC721.sol
  line: 203
  has: 'require(_isApprovedOrOwner(_msgSender(), tokenId), "ERC721: transfer caller is not owner nor approved");'
  says: transferFrom authorizes on the caller, the holder itself on a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  source: '0xd4c059dd9fa1d08e8bf4483fc4f3ad44d17c5c3e'
  file: contracts/ERC721.sol
  lines:
  - 156
  - 166
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender()),
  says: approve authorizes on the caller or on the caller's approval for all
  for:
  - evidence-2
- id: holders
  call: '0xd4c059dd9fa1d08e8bf4483fc4f3ad44d17c5c3e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x97b2E43Ede1a70869c51c95e6b7DACF2b4f9EaE5'
  is: 45
  says: a holder of the mirrored collection holds 45 tokens through this contract
  for:
  - evidence-3
  - whose
- id: mint
  call: '0xd4c059dd9fa1d08e8bf4483fc4f3ad44d17c5c3e'
  fn: ownerOf(uint256)(address)
  args:
  - 964
  is: '0x0Bec8d05cedD14915E6d75D3e417B80186DE485b'
  says: the first token minted in the sale still resolves to its owner
  for:
  - evidence-3
  - whose
- id: sale
  call: '0xd4c059dd9fa1d08e8bf4483fc4f3ad44d17c5c3e'
  fn: mintEndDate()(uint256)
  is: 1643659200
  says: the mint window ended on 31 January 2022, so the sale is closed
  for:
  - justification
- id: own
  call: '0xd4c059dd9fa1d08e8bf4483fc4f3ad44d17c5c3e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd4c059dd9fa1d08e8bf4483fc4f3ad44d17c5c3e'
  is: 0
  says: the contract holds none of its own tokens
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd4c059dd9fa1d08e8bf4483fc4f3ad44d17c5c3e'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: project
  source: '0xd4c059dd9fa1d08e8bf4483fc4f3ad44d17c5c3e'
  file: contracts/Contract.sol
  line: 55
  has: metadataTokenURI = "https://aperacingacademy-metadata.herokuapp.com/metadata/";
  says: the verified source names the ApeRacingAcademy metadata service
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
- who: r-d4c059dd, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-139, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ARA (ApeRacingAcademy), an ERC721 collectible relaying holder signatures through executeMetaTransaction:
    the relay re-calls the contract with the holder appended, and verify recovers with plain ecreover over EIP-712
    and requires it to equal the named holder, with no ERC-1271 path in code. Kept as PQ-19 INFORMATIONAL migration
    notice: a holder whose account takes real code loses the gasless relay, while approve, setApprovalForAll, transferFrom
    and safeTransferFrom all stay open by direct call, so nothing locks — impact liveness. The sale closed (mint
    window ended 2022-01-31, counter 983) and the contract holds no ETH and none of its own tokens, so value.usd
    0. Fix: tell holders to approve or transfer by direct call before moving their accounts to real code. No corrections:
    author and refuter agreed on every field, and verify_card (another model, from --prepare) accepted; the study''s
    LOW rating is re-rated to INFORMATIONAL by the migration-notice rubric.'
- who: "reader-139"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a re-run check: the relay recovers with plain ecrecover and no 1271 path, every relayed act is open by direct call, the sale is closed, and the contract holds no ETH or own tokens."
  claims: "c21c96225fce9274506c57210ea57920ca89da820b69d74f74368891ba9054cc"
related: []
---

## What happens

Holders can approve or transfer through a relayer, signing a meta-transaction the contract verifies against the named holder. Under the fork that fails for holders whose accounts take real code, so the relayed path reverts; direct calls keep working, and an EIP-7702 delegation still verifies.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xd4c059dd9fa1d08e8bf4483fc4f3ad44d17c5c3e#code) recovers each signature and requires it to equal the holder named in the call.
- [transferFrom and approve](https://etherscan.io/address/0xd4c059dd9fa1d08e8bf4483fc4f3ad44d17c5c3e#code) authorize on the caller, so a holder can act by calling the contract directly.
- [Holders](https://etherscan.io/address/0xd4c059dd9fa1d08e8bf4483fc4f3ad44d17c5c3e#code) still own tokens here: one holds 45, and the first token minted in the sale still resolves to its owner.

## Reviewer notes

### Mechanism

executeMetaTransaction takes a holder address, a function and an ECDSA signature over a MetaTransaction struct (nonce, holder, function), requires verify to pass, bumps the holder's nonce and re-calls the contract with the holder appended to the calldata. verify recovers the signature with ecrecover over the EIP-712 domain hash and requires the result to equal the holder address. The re-call's sender is the contract itself, so ContextMixin.msgSender() reads the appended holder from the calldata; approve, setApprovalForAll, transferFrom and safeTransferFrom authorize on that sender, and Ownable's onlyOwner checks it too, so the owner's functions (metadata, lock, sale date, sweeps) are also relayable by the owner's signature. mint uses msg.sender, so a relayed mint would credit the relayer, and the sale is closed anyway (the mint window ended on 31 January 2022; the mint counter stands at 983). Every one of these functions is public, so the same act is open by direct call, where the sender is msg.sender itself. Under EIP-8151 ecrecover returns nothing for an account with real code, so verify fails and the relayed call reverts for a holder whose account has real code; an EIP-7702 delegation still recovers. At the block the contract held no ETH and none of its own tokens; ids 1-963 mirror an older collection at 0xfE00627b8e2319202ff4531eac8B6a6393e6A64C and ids 964-983 were minted in the sale.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: verify compares ecrecover's answer with the holder address and asks the holder's contract nothing (lines 64-73 of NativeMetaTransaction.sol).
- Ruled out: a relay-only act: approve, setApprovalForAll, transferFrom and safeTransferFrom are public and authorize on the caller, so every relayed act is open by direct call; nothing locks.
- Ruled out: a fixed gas stipend on the precompile: the compiler's ecrecover forwards all gas, so the raised recovery cost alone does not break the relay; only code at the holder's account does.
- Ruled out: nothing for the owner's sweeps to move: at the block the contract held no ETH and none of its own tokens, and the tool's value read is $0.
- Ruled out: an upgrade path: the code runs as deployed, not behind a proxy, so the relay's check is fixed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
