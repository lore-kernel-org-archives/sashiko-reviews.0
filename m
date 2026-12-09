Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814836;
	b=IVY5ffBkJR/H2DU+tnUOR539vSbgUpW5i+0OFLCnqErRYZbRlgln9LurYEePLj1c5equ
	 pQpTK4Kn62UwLbTq4wiVrVEobR+jVsfL1Kto2dg5lmV0VtkhL2s1cij7B/pmwwGEL1F1p
	 o5o6eSiZCMB8oujIkRI/9SLavAjOjJBS4kloXIc8wCKrtxaS8A8urZEt0aYmE48UAAxxh
	 MsHmr+5DpBXgZ5yw07pbsKbEGDzm7k/L3zaGtF9P2btkLyVmdCYLnn/o9h53+uw6XPUTo
	 59UvOfMBbDbMq7BQOQhROAKbKR/sH/Qi8tgg+IygKWUkHPaFxCfns42Eqi7aZa6BOEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814836;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:
	 X-Spam-Level:X-Spam-Flag;
	bh=vj5lXXCrdgnhpi7la9uYH0Lo/EPgSSrLkQafoVjqGd0=;
	b=c/4sshcm36ut+3unKnKpwuKmvoKnVO2xNJuL7eCNCU8DbWB+sTt3JITgix2kxoZ085KU
	 w44U8zSu0FVvfwSSG2PHPdIEnQeaYtoZbwFuAIurSfoUTliknNjPIOi/A3PBGt7byzHpC
	 UtdV8MRQ0gHcLMQ4o24DJfEgEjvrQtMog8e6oZ0NdXCUogc2uQXAaDWklHmuVePLDwbKB
	 AUVht8nUSI++vsBc5Zo3Pxf5LylwRdZc6CORGajDTGu4CGxG3S6MDjk26APVKctO8Gnpn
	 q7DoFJ5CAgyTi85PgslgDXTSzrilkKoRC9c9nRKa4NZX8J4gJ3RHnHKzg6nnaDU1dPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=c6TAM6LT;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=jX6WdRiV;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=c6TAM6LT;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=jX6WdRiV;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AF77606A32D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 11:13:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AF77606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=c6TAM6LT;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=jX6WdRiV;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=c6TAM6LT;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=jX6WdRiV
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id BB41B225FC;
	Wed,  9 Dec 2026 11:13:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796814833; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vj5lXXCrdgnhpi7la9uYH0Lo/EPgSSrLkQafoVjqGd0=;
	b=c6TAM6LTyXE8kncduNdVXJDiIZLZzHonbCoGvdJS8Jhv7DMEK9fY3aANRlt4wZsiJNa/QK
	c7nI/GApF9JRSarH9XNBJ4V/zbjEXbDRUW2kcaqDELnZ/Pj5QCoEqLjsqK+IyetTIp4Nhb
	d0nk2NDqvBmkYWc4ALp7VcL412CNhAs=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796814833;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vj5lXXCrdgnhpi7la9uYH0Lo/EPgSSrLkQafoVjqGd0=;
	b=jX6WdRiVQ1xqRT8wz/UnzdAfeymdToe3Q8q0lXdKDYP9z/mIgYzhwERwSi1z2WxdEUgZox
	gTktAj5DixLiyjBQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796814833; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vj5lXXCrdgnhpi7la9uYH0Lo/EPgSSrLkQafoVjqGd0=;
	b=c6TAM6LTyXE8kncduNdVXJDiIZLZzHonbCoGvdJS8Jhv7DMEK9fY3aANRlt4wZsiJNa/QK
	c7nI/GApF9JRSarH9XNBJ4V/zbjEXbDRUW2kcaqDELnZ/Pj5QCoEqLjsqK+IyetTIp4Nhb
	d0nk2NDqvBmkYWc4ALp7VcL412CNhAs=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796814833;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vj5lXXCrdgnhpi7la9uYH0Lo/EPgSSrLkQafoVjqGd0=;
	b=jX6WdRiVQ1xqRT8wz/UnzdAfeymdToe3Q8q0lXdKDYP9z/mIgYzhwERwSi1z2WxdEUgZox
	gTktAj5DixLiyjBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 709FA134C6;
	Wed,  9 Dec 2026 11:13:53 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id j7YLE/E3GWusaAAAD6G6ig
	(envelope-from <hare@suse.de>); Wed, 09 Dec 2026 11:13:53 +0000
Message-ID: <73d1fbf7-58b1-4158-afb0-bc91ef40a413@suse.de>
Date: Wed, 9 Dec 2026 12:13:53 +0100
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 07/15] nvme-auth: switch to use 'struct key'
To: sashiko-reviews@lists.linux.dev, Hannes Reinecke <hare@kernel.org>,
 Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261208-dhchap-keyring-v4-v8-7-78b559207d47@kernel.org>
 <sashiko-outbox-256499@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <sashiko-outbox-256499@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-13.29 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-0.999];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	FROM_HAS_DN(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[17];
	MIME_TRACE(0.00)[0:+];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	MID_RHS_MATCH_FROM(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email]
X-Spam-Score: -13.29
X-Spam-Level: 
X-Spam-Flag: NO

On 12/8/26 1:46 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] nvme-auth: commit message claims dhchap key type and read
>    callback are new
> - [Low] nvme-keyring: missing key->sem locking docs on
>    nvme_dhchap_psk_hash()
> --
> 
> commit a4a5b5f8ae67d433412f10b5cf2c7cfa64ffa81f
> Author: Hannes Reinecke <hare@kernel.org>
> 
> nvme-auth: switch to use 'struct key'
> 
> This commit drops struct nvme_dhchap_key and converts the NVMe host and
> target authentication code to store and manage dhchap keys via struct key.
> 
>> This patch introduces a new key type 'dhchap' to store the DH-HMAC-CHAP
>> keys and modify handling functions to use 'struct key'.
>> The now unused 'struct nvme_dhchap_key' definitions are dropped.
>> The 'dhchap' keys are stored with a random UUID as description, and
>> a ->read callback is implemented to generated the encoded data string
>> as defined in the NVME base specification.
> 
> [Severity: Low]
> Should this commit message be updated to match the changes in this patch?
> 
> The dhchap key type and its ->read callback nvme_dhchap_psk_read() were
> already added in commit "nvme-keyring: add 'dhchap' key type".  This
> patch adds the create, lookup, and hash helpers, drops struct
> nvme_dhchap_key, and converts host and target auth to use struct key.
> 
> [ ... ]
> 
>> diff --git a/drivers/nvme/common/keytype_dhchap.c b/drivers/nvme/common/keytype_dhchap.c
>> index 8d00f2f754303..2f43517e38bc1 100644
>> --- a/drivers/nvme/common/keytype_dhchap.c
>> +++ b/drivers/nvme/common/keytype_dhchap.c
>> @@ -220,6 +220,51 @@ static struct key_type nvme_dhchap_psk_key_type = {
>>   	.read           = nvme_dhchap_psk_read,
>>   };
> 
> [ ... ]
> 
>> +u8 nvme_dhchap_psk_hash(struct key *key)
>> +{
>> +	const struct user_key_payload *upayload;
>> +	u8 hmac;
>> +
>> +	if (!key)
>> +		return 0;
>> +	upayload = user_key_payload_locked(key);
>> +	hmac = upayload->data[upayload->datalen + 5];
>> +	return hmac;
>> +}
>> +EXPORT_SYMBOL_GPL(nvme_dhchap_psk_hash);
> 
> [Severity: Low]
> Should nvme_dhchap_psk_hash() document its locking and key-validation
> requirements, or carry a _locked suffix?
> 
> Unlike nvme_dhchap_psk_lookup() and nvme_dhchap_psk_create(), this
> exported helper has no kernel-doc comment.  It calls
> user_key_payload_locked() (requiring key->sem) and dereferences
> upayload->data assuming an instantiated dhchap key.
> 
> The unlocked debug calls in nvmet_setup_auth() are removed later in
> commit "nvmet-auth: parse dhchap key from configfs attribute", leaving
> nvme_auth_transform_key() as the only caller, which holds key->sem.
> 
Updated the function description for the next version.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
