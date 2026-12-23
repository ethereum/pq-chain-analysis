---
id: cryptofast-d81d7b0e-rotate-signer-before-migrating
format: 2
title: CryptoFast signers must be replaced before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer moves its account to real code, and the signers can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd81d7b0ef1944140976e14c81a5e63b576c63563'
  name: CryptoFast
  code: verified
  code_url: https://etherscan.io/address/0xd81d7b0ef1944140976e14c81a5e63b576c63563#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Replace a signer with addSigner and removeSigner, signed by every signer, before that signer's account takes
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xd81d7b0ef1944140976e14c81a5e63b576c63563'
  file: contracts/MultiSignContract.sol
  lines:
  - 179
  - 186
  has: ecrecover(
  says: verify compares the stored signer with the address ecrecover returns, and nothing else
  for:
  - evidence-1
  - justification
  - what
- id: loop
  source: '0xd81d7b0ef1944140976e14c81a5e63b576c63563'
  file: contracts/MultiSignContract.sol
  lines:
  - 106
  - 117
  has: verify(signers[i], multiSigTx, sigR[i], sigS[i], sigV[i])
  says: every stored signer's signature must verify, or the call reverts
  for:
  - evidence-1
  - what
- id: allsigs
  source: '0xd81d7b0ef1944140976e14c81a5e63b576c63563'
  file: contracts/MultiSignContract.sol
  lines:
  - 99
  - 104
  has: sigR.length == signers.length
  says: multiSigFunction requires one signature per stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: selfcall
  source: '0xd81d7b0ef1944140976e14c81a5e63b576c63563'
  file: contracts/MultiSignContract.sol
  lines:
  - 125
  - 128
  has: address(this).call(
  says: after the signatures pass, multiSigFunction calls the contract itself with the signed data
  for:
  - action
  - evidence-1
  - what
- id: onlymulti
  source: '0xd81d7b0ef1944140976e14c81a5e63b576c63563'
  file: contracts/MultiSignContract.sol
  line: 53
  has: msg.sender == address(this)
  says: onlyMultiSign functions run only when the contract calls itself
  for:
  - action
  - evidence-1
  - what
- id: add
  source: '0xd81d7b0ef1944140976e14c81a5e63b576c63563'
  file: contracts/MultiSignContract.sol
  lines:
  - 151
  - 153
  has: function addSigner(address newSigner) external onlyMultiSign
  says: addSigner appends a signer, only through the multisig
  for:
  - action
  - evidence-1
  - justification
  - what
- id: remove
  source: '0xd81d7b0ef1944140976e14c81a5e63b576c63563'
  file: contracts/MultiSignContract.sol
  lines:
  - 155
  - 168
  has: function removeSigner(address signerToRemove) external onlyMultiSign
  says: removeSigner deletes a signer, only through the multisig
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0xd81d7b0ef1944140976e14c81a5e63b576c63563'
  file: contracts/MultiSignContract.sol
  lines:
  - 144
  - 149
  has: function withdraw(address recipient) external onlyMultiSign
  says: withdraw sends the ETH balance, only through the multisig
  for:
  - evidence-1
  - what
- id: rescue
  source: '0xd81d7b0ef1944140976e14c81a5e63b576c63563'
  file: contracts/MultiSignContract.sol
  lines:
  - 133
  - 142
  has: external onlyMultiSign
  says: rescueERC20 sends a token balance, only through the multisig
  for:
  - evidence-1
  - what
- id: fee
  source: '0xd81d7b0ef1944140976e14c81a5e63b576c63563'
  file: contracts/MainContract.sol
  line: 84
  has: uint256 amountFee = (_amount * taxFee) / 100;
  says: the amount forwarded is reduced by taxFee percent
  for:
  - what
- id: native
  source: '0xd81d7b0ef1944140976e14c81a5e63b576c63563'
  file: contracts/MainContract.sol
  line: 95
  has: payable(to).transfer(amountToSend);
  says: an ETH payment forwards the amount less the fee
  for:
  - what
- id: tokenin
  source: '0xd81d7b0ef1944140976e14c81a5e63b576c63563'
  file: contracts/MainContract.sol
  line: 113
  has: iToken.transferFrom(msg.sender, address(this), amount)
  says: a token payment pulls the full amount into the contract
  for:
  - what
- id: tokenout
  source: '0xd81d7b0ef1944140976e14c81a5e63b576c63563'
  file: contracts/MainContract.sol
  line: 116
  has: iToken.transfer(to, amountToSend)
  says: a token payment forwards the amount less the fee
  for:
  - what
- id: feeslot
  storage: '0xd81d7b0ef1944140976e14c81a5e63b576c63563'
  slot: 6
  is: 1
  says: taxFee is 1, a 1% fee
  for:
  - what
- id: count
  storage: '0xd81d7b0ef1944140976e14c81a5e63b576c63563'
  slot: 3
  is: 2
  says: the signers array holds two entries
  for:
  - evidence-2
  - what
- id: signer0
  call: '0xd81d7b0ef1944140976e14c81a5e63b576c63563'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0xbed0dcb666687854186038f23bfead4b45651c94'
  says: the first signer
  for:
  - evidence-2
  - what
- id: signer1
  call: '0xd81d7b0ef1944140976e14c81a5e63b576c63563'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0x225f17f7e6d90bcea29c2767079c392a43e22bb0'
  says: the second signer
  for:
  - evidence-2
  - what
- id: signer2
  call: '0xd81d7b0ef1944140976e14c81a5e63b576c63563'
  fn: signers(uint256)(address)
  args:
  - 2
  reverts: true
  says: there is no third signer
  for:
  - evidence-2
  - what
- id: code0
  code: '0xbed0dcb666687854186038f23bfead4b45651c94'
  is: empty
  says: the first signer has no code
  for:
  - evidence-2
- id: code1
  code: '0x225f17f7e6d90bcea29c2767079c392a43e22bb0'
  is: empty
  says: the second signer has no code
  for:
  - evidence-2
- id: nonce0
  nonce: '0xbed0dcb666687854186038f23bfead4b45651c94'
  is: 0
  says: the first signer has never sent a transaction
  for:
  - evidence-2
- id: nonce1
  nonce: '0x225f17f7e6d90bcea29c2767079c392a43e22bb0'
  is: 0
  says: the second signer has never sent a transaction
  for:
  - evidence-2
- id: txnonce
  storage: '0xd81d7b0ef1944140976e14c81a5e63b576c63563'
  slot: 5
  is: 0
  says: 'the multisig nonce is 0: multiSigFunction has never completed'
  for:
  - evidence-2
- id: payments
  storage: '0xd81d7b0ef1944140976e14c81a5e63b576c63563'
  slot: 10
  is: 0
  says: 'the payments list is empty: no payment is recorded'
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd81d7b0ef1944140976e14c81a5e63b576c63563'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: wl
  source: '0xd81d7b0ef1944140976e14c81a5e63b576c63563'
  file: contracts/MainContract.sol
  line: 82
  has: if (whitelist[msg.sender]) return _amount;
  says: a whitelisted sender pays no fee
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-d81d7b0e, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: CryptoFast withdraw and signer changes need both stored signers'' ECDSA signatures;
    the signers can be replaced first; never used. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "08965acf1f5d9fcb071821f922ba3445aac6c09eeffba6e10b873431dd9de310"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signers lose; a signer sends multiSigFunction itself (onlySigner, MultiSignContract.sol:93-98) and calls each migrated signer's wallet first so that it vouches for its signature in verify (MultiSignContract.sol:179-186); every signature needed is a co-signer's of the same fixed-owner wallet, and withdraw/rescueERC20 pay any recipient the signers choose (MultiSignContract.sol:133-149), so no 2,300-gas transfer locks the ETH."
related: []
---

## What happens

CryptoFast forwards ETH and token payments and keeps a 1% fee from senders outside its whitelist. Withdrawing funds or changing its two signers needs an ECDSA signature from every signer. If a signer moves its account to real code, both stop; an EIP-7702 delegation keeps working.

## Evidence

- [multiSigFunction](https://etherscan.io/address/0xd81d7b0ef1944140976e14c81a5e63b576c63563#code) recovers one ECDSA signature per stored signer and runs withdraw, rescueERC20, addSigner or removeSigner.
- Its two [signers](https://etherscan.io/address/0xd81d7b0ef1944140976e14c81a5e63b576c63563#readContract) have no code and have never sent a transaction; no payment is recorded and the signed function has never run.

## Reviewer notes

### Mechanism

multiSigFunction (MultiSignContract.sol 93-131) is open only to a stored signer (onlySigner), requires one (r, s, v) per stored signer, and for each signer i requires ecrecover of the EIP-712 hash of (nonce, signer i, call data) to equal signers[i] (verify, 170-187). It then calls the contract itself with the given data. withdraw, rescueERC20, addSigner and removeSigner are onlyMultiSign (msg.sender == this), so they run only through that self-call. Under EIP-8151 a signer whose account has real code recovers to nothing, verify fails, and every multisig action, including replacing that signer, reverts. The payment functions (MainContract.sol) need no signature: they forward the amount less a 1% fee (taxFee = 1 in storage), which stays in the contract and leaves only by withdraw or rescueERC20. At block 26,438,999: two signers, both without code and with nonce 0; _txNonce 0; payments array empty; 0 ETH; no owner or admin.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: verify (lines 170-187) compares ecrecover with the stored signer and asks nothing else.
- Ruled out: a direct path: withdraw, rescueERC20, addSigner and removeSigner require msg.sender == address(this) (line 53); only multiSigFunction's self-call reaches them. addToWhitelist is a direct signer call but only waives the fee.
- Ruled out: a break with nobody migrating: ecrecover is the Solidity builtin, which forwards the available gas; no fixed gas amount and no replay in the dossier.
- Ruled out: a signature held and acted on by another party: each signature is checked in the same call that uses it.
- Ruled out: holdings: 0 ETH at the block; token balances were not enumerated, so the card makes no claim that it holds nothing, and whose stays empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
