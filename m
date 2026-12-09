Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812430;
	b=K+Sm778vchLWLpPJ0bA0Uieb3KcIkB9oKmtah5ArMZDnhXxuKi4fTmTb7+/m9G/M6H7r
	 sACJAD8eMbjGbRCQzoCrYgn7HMRJm5ntTw75OyBYNs9QDQHD2wWZww4qaCQKZVdf81LVx
	 RGsfqOX9/zUVih/0UnawhCfE43rWjezkFeqi6ZNg1ub0y8t1oS8H2Xyak17KYxbXRdIKI
	 Edzwr3LWeSTaoYEcuQObvN1EXYvjB358kpcvMfEpLPgFiLWp/Ruquug1nx/pdi0biIyGe
	 ZC4DdhACA2to/EWEJDykexbF6yDpiOe0gLQBkzGVm4RRBFo8iVh1xZKWPXvgypAAUjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=t6vw8L6A17IONtat2RsTKxzJpHfIHLR4xHNYFMslX6Y=;
	b=BIigC0JB6YI0sR/3YskTt4sF+FSTKMy+1+PR3HqIqRopenKtZKa8txoV5+GdLUAcUju6
	 OFlRhMcVdkkyqlXvihMpO/7bvXNVfZ9z4vC1/5q8o20n5fSgPCNfb7uaKbHYMXZ/9/z6I
	 4Q1XO0Nl+66SKAIKfrZ12yGygBuW01C9oc9+CB1wp0gknnfJ48HWsCSioFtoRqNm9v02q
	 boKlRwn+l/QzB2hxw8fQJGC0aXsEmEd2B00BoI9Bv5uHS/xP7vJeNX1v1Di1da/wcNV6D
	 PzjMi4TW3dl1SKvZCESyTz2UGGYXjVEgGd53dBHGaEloU8A6/ZLS9pSsAKnvvVYWFfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=cycEwRp+;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C49E8606A334
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 10:33:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C49E8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=cycEwRp+
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so4687505e9.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 09 Dec 2026 02:33:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796812428; x=1797417228; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t6vw8L6A17IONtat2RsTKxzJpHfIHLR4xHNYFMslX6Y=;
        b=cycEwRp+N25bm6In3IM0PduUrS6p7ednvukX33+/SB28iynOfDEHE3hnYT/V85F5RM
         WsYjW+BfxjXHohOg+Cf8VufJX4fZhfsJ8V9ih2P/dslvlPhyOGtaU/7tvKG3rwqRlZfY
         MJpJDghK19e7Jp0hvIjOYF6xZo1rjkQNmpc5E20/ov7pCOfIwBbtGQs98jnFRd0/3m0Y
         8qDDGwde3o6IYSXcqb2g8rd8+7RpAA9exE72pfhwg2t+M1lUD0QpXxyw7Gcoz1icumqA
         xxPwB7LDoFoMa/Zm8wdK6JNZa8acqtV++8kh/JqaQxQAb/oOk3ER7kNsY1ksDi3VydgN
         RttA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812428; x=1797417228;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t6vw8L6A17IONtat2RsTKxzJpHfIHLR4xHNYFMslX6Y=;
        b=fzdK3BSnIzwQ9D82GYUtnDGXnRNRZF97pbjjtaFWszrKijb/dSakfR2u3t/J0WkVIq
         fP+ndBfhqQWUUzw3dEZpAFhLrcwCVmaBYh/2DchRZl+iYUwO+a9405+EsUjKEwCaVQba
         8irnb+PvnfmZZw2bwvhk+WRD1kH4PVO4prffKA8ZGV1+ILOQboTbx7EgZhYvZjYPgR9G
         zBRNDQYV62M6FNFSYaDcBacc18TfZuoL0aurGPbjl4/BHs7Wnav3s+AJYm4hX4ncpEva
         eEt+uEnP8ZPkopJhF6gYzyIyo785fzl+4E9R5MSxKgQ5TveZVuy6n0gHHCbrM5DrcwrH
         MqxA==
X-Gm-Message-State: APuU4Z8QSrfUkURPDH+e8BznfNnsLRbGQyoiylJM18tmSyyckkik9hB9
	MJDzMP0XFPcuGfre/bhqx67PRBCL/d0o8whNUMwvQjjzdgUU2YFKjz+h1epmHGHK2EBs9gO3qHc
	T9BCz
X-Gm-Gg: AZFdTZc2CWu5i4DJff40qKwoFVD9YvsZTcUDkRQonL4j3ythiPF9k7Q67hLI/rurbbR
	5rmxwspHMf0W+OgqukB2azN1tRekyN1fkstPYKdDibP36mqophAG8OoMG81EZdTZRl5Gcs3K7Iq
	qyHFV1ohQbhlUmTbR9qCTEdsTXFUaxl4mKxuDGhpUrqCRpQPqh0me6OtPWSkZDro8nfWqUjJDW+
	ZeEvhwsrIhpEBbGxeN0gtyysASdRTdp6AsRVATrqhnsV3ZAyjMVBmFF3E7suES97GIzPxKtLuzK
	3OlnwrLmVHNM9SX7hyqL9rKN61sHKizen+JcCo1BI9+ovzZRwc646gkr0ifKd7QjjsTakmzwrsH
	UF+GRGtYDQDIvH+q68qUAcrkPNu8LVqboSrpW3EJQNGR60VUs4SMpv7GgpNFEtH+SOANDphESk7
	PEAKbj//yHCU2TTDtnrBbAfZE3AW0O0PS6HJ0PoiUpjC8ne+4tsqZ1LgFRvZAYCtt2f5otUbSPg
	BCwQAVQGowO3DQZKrPlvaafcVJTR1kbtSM3kP4pjkvyrDzN8IDT8ljCQ9+d38tZT2Go9vYsuK7H
	WjJ2Ak22+Zvm1+6++Vj46wtV7gA8W/FmasW9YyF7uTjTyztxjP4ZiN8qWcujlwbBpXlZeiI=
X-Received: by 2002:a05:600c:1384:b0:4b1:2026:6b41 with SMTP id 5b1f17b1804b1-4bc0ed3a289mr47089725e9.30.1796812428187;
        Wed, 09 Dec 2026 02:33:48 -0800 (PST)
Received: from ?IPV6:2001:a61:1390:4f01:37b7:f55f:9186:f9dd? ([2001:a61:1390:4f01:37b7:f55f:9186:f9dd])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11b0573bsm25155545e9.0.2026.12.09.02.33.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:33:47 -0800 (PST)
Message-ID: <6ab68394-1e32-43ed-9121-627525ba0584@suse.com>
Date: Wed, 9 Dec 2026 11:33:47 +0100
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
Subject: Re: [PATCH v3 1/5] USB: core: add helpers to kill and poison several
 urbs at once
To: sashiko-reviews@lists.linux.dev, Mateusz Sikora <ms1qaz@gmail.com>
Cc: linux-usb@vger.kernel.org
References: <20261208160626.17200-1-ms1qaz@gmail.com>
 <20261208160626.17200-2-ms1qaz@gmail.com> <sashiko-outbox-257026@kernel.org>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <sashiko-outbox-257026@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 08.12.26 17:28, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] usb: core: usb_stop_urbs() redundantly calls usb_kill_urb() in
>    wait loop
> --
> 
> commit 63ffa6db157f4b39d70876736ffc2aecc2df65d8
> Author: Mateusz Sikora <ms1qaz@gmail.com>
> 
> USB: core: add helpers to kill and poison several urbs at once
> 
> This commit adds usb_kill_urbs() and usb_poison_urbs() to block and unlink
> an array of URBs before waiting for any of them to complete.
> 
>> diff --git a/drivers/usb/core/urb.c b/drivers/usb/core/urb.c
>> index ae0d61b5081f4..5cb31a7bd73e4 100644
>> --- a/drivers/usb/core/urb.c
>> +++ b/drivers/usb/core/urb.c
>> @@ -806,6 +806,79 @@ void usb_block_urb(struct urb *urb)
>>   }
>>   EXPORT_SYMBOL_GPL(usb_block_urb);
>>   
>> +static void usb_stop_urbs(struct urb **urbs, unsigned int count, bool poison)
>> +{
>> +	unsigned int i;
>> +
>> +	might_sleep();
>> +
>> +	for (i = 0; i < count; i++)
>> +		usb_block_urb(urbs[i]);
>> +	/*
>> +	 * Order the writes of urb->reject above before the reads of
>> +	 * urb->use_count below, as in usb_kill_urb().
>> +	 */
>> +	smp_mb__after_atomic();
>> +
>> +	for (i = 0; i < count; i++) {
>> +		struct urb *urb = urbs[i];
>> +
>> +		if (urb && urb->dev && urb->ep)
>> +			usb_hcd_unlink_urb(urb, -ENOENT);
>> +	}
>> +
>> +	for (i = 0; i < count; i++)
>> +		usb_kill_urb(urbs[i]);
> 
> [Severity: Low]
> Does calling usb_kill_urb() here repeat the blocking, memory barrier, and
> usb_hcd_unlink_urb() work already done by the first two loops?

Yes, but it also waits for the completion handlers to finish. Hence it
cannot be left out.

> For every still-in-flight URB, the second usb_hcd_unlink_urb() acquires
> hcd_urb_unlink_lock with IRQs disabled and re-enters urb_dequeue() under
> the HCD spinlock, where usb_hcd_check_unlink_urb() scans urb->ep->urb_list
> only to return -EBUSY (and triggers duplicate dequeue tracepoints).

Correct.
  
> Since all URBs are already blocked and unlinked, could this loop wait
> directly with wait_event(usb_kill_urb_queue, atomic_read(&urb->use_count)
> == 0) for each URB with non-NULL urb->dev and urb->ep?

Yes, but that would be a layering violation. A device driver for an
interface is not allowed to touch the use_count member of struct urb.

If we really wanted to do that it would take a new API provided
by usbcore.

	HTH
		Oliver

> 

