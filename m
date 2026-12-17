Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498007;
	b=D2mRCDAeUbQDu1MQ4R+eJBqM/1t+gNPHJC0sQTjdOT7ARYPIbsqpW34B1jthjHttsaaO
	 HPwAJT6zT60dl3WLdpKr/FvSx2hPmr+Ynocu2enQTUpusjdfsb6HLwHjPaYV45MkTsGml
	 xiqVD+cynNT96OM2XrIHV7d2+zmuMgt6SjNwItWcbsULaTv4LJepue4RcnwfLaltjDl0D
	 8xEQySx3ImI+jqU3I4NNgex8CXs8hxxdAvotYt2m3hb7C3obFvHelZ72XQl010E+Yylyr
	 lD1YmeH1qHP3cvuJeQuugQOU9KNF65imusJ3BpBVjcXb51f5UQuMhowT0nv4ndI28pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498007;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Rspamd-Queue-Id:
	 X-Rspamd-Action:X-Spam-Flag:X-Rspamd-Server:X-Spamd-Result:
	 X-Spam-Level:X-Spam-Score;
	bh=UmuHZ6/QJionRtW5YNHTIGsx0TzEnwWliryyQk3DMA8=;
	b=V65Kl7tPmr7ZmO8AQIVhnP1vXjrPkjbI6/u2x/SbqNgyQRbSbjmtQ0rU/EmZnkQnfjJV
	 3CkiUn51dASuDOVq7WJ3Qdcpdxve7ikOrdab/+je+CdjaLBJv6kZDzfPzXCzeDR7W9r9i
	 rzN5WodZ+D7KYy2GdieNKyvwA6vIuSGfT/tJKqCB2KC81Qt+2QmxVJA8Ocb5IJN84KLvY
	 Rcbo/Q/ACS1RiK5c42SvVtkMeFkDgnnSwju8d0Mp+fqIOiLuSumFtEPGAN23eB2unvnbt
	 5AMqtk4LNVCNeEG73wY+2jSFWgpocSHj/2ziR7UcGm7gu70tlmrpXDElY0WQ40brwbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=xAGtVGSm;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ND2VneZs;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=X8EhpNM5;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=trFLd6q1;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E125606A680
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 09:00:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E125606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=xAGtVGSm;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ND2VneZs;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=X8EhpNM5;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=trFLd6q1
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 21BBF1F808;
	Thu, 17 Dec 2026 09:00:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797498004; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UmuHZ6/QJionRtW5YNHTIGsx0TzEnwWliryyQk3DMA8=;
	b=xAGtVGSm3OA9HdF+HJl8hz0HmxYfAOozyukHV1BZFgwihrMTLgoXPNk9ECFCMDeF6eFeGk
	7g/KEQzSjRfHz3Xg1YVRGOomJ3n9tU1NdK5csciCWVfp/sen7HirbCEZaZL4k5vcYhXvXx
	KVirWrcHLHTg5HWzJkMNiYgTbMrXaPE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797498004;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UmuHZ6/QJionRtW5YNHTIGsx0TzEnwWliryyQk3DMA8=;
	b=ND2VneZs+mjcm/ucCcvuruy7fqubXYEwqg0YrvyLIUqeGNf1NEx6yWOXMGaJYsuOmQoPWp
	Rul7ZswDl3auzUAw==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=X8EhpNM5;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=trFLd6q1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797498003; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UmuHZ6/QJionRtW5YNHTIGsx0TzEnwWliryyQk3DMA8=;
	b=X8EhpNM5+vqVW8d7vGKP4PFTVDrv4BtAri61zbkoEDn+hfRfcWgk9GFtu3Ii3lt6dvBwU6
	PMB/8J1z1bdE/DotOk1OMHIcMGSu2e98GeXSu+Z2WYgs+91tWRfjekcj505MBNG7X3vz1P
	4FSSNsPc1i8hjsuCA58V4aweXXWnFpc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797498003;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UmuHZ6/QJionRtW5YNHTIGsx0TzEnwWliryyQk3DMA8=;
	b=trFLd6q1d8rhXKuc6N2GMAzwZ8Jzq9MYQf5NC8QkmGY+fC0gP+39VonxDz7n2sH+fgbuVL
	us1C5Famw/vN81DQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 75F8513506;
	Thu, 17 Dec 2026 09:00:02 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id SLFhE5KkI2t7PwAAD6G6ig
	(envelope-from <hare@suse.de>); Thu, 17 Dec 2026 09:00:02 +0000
Message-ID: <25e0182e-0103-42a6-9562-a794de09aa93@suse.de>
Date: Thu, 17 Dec 2026 09:59:57 +0100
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
Subject: Re: [PATCH v10 01/11] nvme-auth: modify nvme_auth_transform_key() to
 return status
To: sashiko-reviews@lists.linux.dev, Hannes Reinecke <hare@kernel.org>,
 Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
References: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
 <20261216-dhchap-keyring-v4-v10-1-2aa8028e00fa@kernel.org>
 <sashiko-outbox-273516@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <sashiko-outbox-273516@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 21BBF1F808
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-14.50 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_LOW(-1.00)[suse.de:dkim];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	MX_GOOD(-0.01)[];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[17];
	MIME_TRACE(0.00)[0:+];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Level: 
X-Spam-Score: -14.50

On 12/16/26 5:45 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] nvme-auth: nvme_auth_transform_key() return convention diverges
>    and lacks doc
> --
> 
> commit 89586162ee80a909471ba371b32130c36887c17e
> Author: Hannes Reinecke <hare@kernel.org>
> 
> nvme-auth: modify nvme_auth_transform_key() to return status
> 
> This commit changes nvme_auth_transform_key() to return the transformed
> secret as a raw buffer through an output parameter instead of a
> struct nvme_dhchap_key, and updates its host and target callers to free
> the buffer with kfree_sensitive().
> 
>> diff --git a/drivers/nvme/common/auth.c b/drivers/nvme/common/auth.c
>> index 1fdc4e4ed0b94..308af3d7c7383 100644
>> --- a/drivers/nvme/common/auth.c
>> +++ b/drivers/nvme/common/auth.c
>> @@ -317,37 +317,40 @@ static int nvme_auth_hash(u8 hmac_id, const u8 *data, size_t data_len, u8 *out)
>>   	return -EINVAL;
>>   }
>>   
>> -struct nvme_dhchap_key *nvme_auth_transform_key(
>> -		const struct nvme_dhchap_key *key, const char *nqn)
>> +int nvme_auth_transform_key(const struct nvme_dhchap_key *key, const char *nqn,
>> +			    u8 **transformed_secret)
>>   {
>>   	struct nvme_auth_hmac_ctx hmac;
>> -	struct nvme_dhchap_key *transformed_key;
>> -	int ret, key_len;
>> +	u8 *key_data;
>> +	size_t transformed_len;
>> +	int ret;
>>   
>>   	if (!key) {
>>   		pr_warn("No key specified\n");
>> -		return ERR_PTR(-ENOKEY);
>> +		return -ENOKEY;
>>   	}
>>   	if (key->hash == 0) {
>> -		key_len = nvme_auth_key_struct_size(key->len);
>> -		transformed_key = kmemdup(key, key_len, GFP_KERNEL);
>> -		if (!transformed_key)
>> -			return ERR_PTR(-ENOMEM);
>> -		return transformed_key;
>> +		key_data = kzalloc(key->len, GFP_KERNEL);
>> +		if (!key_data)
>> +			return -ENOMEM;
>> +		memcpy(key_data, key->key, key->len);
>> +		*transformed_secret = key_data;
>> +		return key->len;
>>   	}
>>   	ret = nvme_auth_hmac_init(&hmac, key->hash, key->key, key->len);
>>   	if (ret)
>> -		return ERR_PTR(ret);
>> -	key_len = nvme_auth_hmac_hash_len(key->hash);
>> -	transformed_key = nvme_auth_alloc_key(key_len, key->hash);
>> -	if (!transformed_key) {
>> +		return ret;
>> +	transformed_len = nvme_auth_hmac_hash_len(key->hash);
>> +	key_data = kzalloc(transformed_len, GFP_KERNEL);
>> +	if (!key_data) {
>>   		memzero_explicit(&hmac, sizeof(hmac));
>> -		return ERR_PTR(-ENOMEM);
>> +		return -ENOMEM;
>>   	}
>>   	nvme_auth_hmac_update(&hmac, nqn, strlen(nqn));
>>   	nvme_auth_hmac_update(&hmac, "NVMe-over-Fabrics", 17);
>> -	nvme_auth_hmac_final(&hmac, transformed_key->key);
>> -	return transformed_key;
>> +	nvme_auth_hmac_final(&hmac, key_data);
>> +	*transformed_secret = key_data;
>> +	return transformed_len;
>>   }
>>   EXPORT_SYMBOL_GPL(nvme_auth_transform_key);
> 
> [Severity: Low]
> Should nvme_auth_transform_key() return 0 with a size_t * length
> out-parameter instead of returning the positive byte length?
> 
> Every other exported int nvme_auth_*() helper returns 0 on success, and
> nvme_auth_generate_psk() in the same file uses u8 **ret_psk and
> size_t *ret_len out-parameters.  Returning a positive length also diverges
> from the commit message and invites future callers to check if (ret).
> 
> This exported function also changes ownership so callers must free
> *transformed_secret with kfree_sensitive() instead of nvme_auth_free_key()
> and leaves *transformed_secret untouched on error.  Adding kernel-doc
> would document both the return convention and the freeing requirement.
> 

Added a kernel doc for the function.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
