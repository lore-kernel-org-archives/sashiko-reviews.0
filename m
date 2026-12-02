Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796236227;
	b=0aCmdpU9/n2rozBgwuo8XN0yEKmnkEsonbPkPZGXziy/jMTaTrfylcxS3Bv3uqcWGDQQ
	 q16nWXuXGYJ9Gg43ksLA9gkDs4e+sdLFp/egD+M8R9O33xnxUF9SNAmcGBJBJo7pRvRKr
	 QWMqg8YcUphXsdlCIyQH0xC1PvI938OHaClTPFcP1hA4+1jobot0oZXRNDLF1fh4R3Exp
	 fRLTSR5lMW2XbBJUIu+H8mEwaxPY8kp2lLl1bTYiRtwQOQpFFSnGisYktE3EizEoShsgs
	 PnW4qO3UhrOi2JfaYgZZpMlWmnsx0bUJu5mgJSN0x/j1sKrqBzgjxIP/wtGnYr0+oVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236227;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=0G/pRCJuM1bZP2UFrEoipnTO41yJOCFBE3nOqpsbjgY=;
	b=SElALTCPZLVw+7HJhai3ImfMfi1rHNiX2cIga+KRUG3loNNzGRInrKjPnGYfP539ENJC
	 5ROxbDv7tGaPlyZmWMUxC5hPu8f6JsyQMie+nD/ysOFweKU9Z8SGrEbs8QRiSh5VmQYCI
	 CsT6AtR8ZtPpCERUY0EZFvNoLURBJvepN4b87If1MAYm4PyA+zpoj/rci0L6DJChbosy1
	 zDX4EW+KMk54MNRiK3uieZHIeVg1qaUsWmL4TqRFbo9H0XMawHXdQAI2OkS64xnnVOYDr
	 GjEHDRwIQH2eIwtvSCS+ozuOO4IzqYFR0vV+zzHBAOMOCtG+1YQRcbDnR5K42iuGWiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=Igalia.com;
	spf=pass smtp.mailfrom=Igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=SSZjlyr6;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 163ED606A688
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 18:30:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 163ED606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=Igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=SSZjlyr6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=0G/pRCJuM1bZP2UFrEoipnTO41yJOCFBE3nOqpsbjgY=; t=1796236224; x=2111596224; 
	b=SSZjlyr65j6TtJZVEKTCiw8tngbaKOBmoEchtgBy4ElnXP0qBSb3zrCeNBBfIULlp+UMT53hvKm
	gUZWNa4kUMyDLWkH3OMZDAFHtNGSwDVyaS0PsfWFCAkB8aCtSms1zyqaF2LQFgPk473VMORQ6WLpS
	uofITD2/t7+d6G5u9dIBolXBWQCVSRzTxuLenHcnDEyxAALaYGxqofaX9Gmv5baJBWwqMErRMFTY8
	4uX6n3T5d4Yc9b0im9ABusgjUguQIyMDajziJTMi1aE6HWfZZIXJzyVtwnINuB/0IWrZiOFzV0TI6
	2cFAILzViaZmalimJXF+p3lK0sl1fC7ES4bQ==;
Received: from c-73-157-168-91.hsd1.or.comcast.net ([73.157.168.91] helo=[192.168.1.133])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <John.Harrison@Igalia.com>)
	id 1xYp5r-00000001IEh-3IF4;
	Wed, 02 Dec 2026 19:30:15 +0100
Message-ID: <bdb8b103-55ff-43df-adc7-4f035ea7e8c5@Igalia.com>
Date: Wed, 2 Dec 2026 10:30:10 -0800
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
Subject: Re: [PATCH v8 1/7] drm: writeback: Refactor drm_writeback_connector
 structure
To: sashiko-reviews@lists.linux.dev, Suraj Kandpal <suraj.kandpal@intel.com>,
 dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Cc: wsa+renesas@sang-engineering.com
References: <20261126042835.436307-1-suraj.kandpal@intel.com>
 <20261126042835.436307-2-suraj.kandpal@intel.com>
 <sashiko-outbox-234745@kernel.org>
Content-Language: en-GB
From: John Harrison <John.Harrison@Igalia.com>
In-Reply-To: <sashiko-outbox-234745@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/25/26 20:47, sashiko-bot@kernel.org wrote:
> [ ... ]
>
>> @@ -2691,19 +2746,24 @@ struct drm_connector {
>>   	/**
>>   	 * @wb_initialized:
>>   	 *
>> -	 * Set when the connector is embedded in a &struct
>> -	 * drm_writeback_connector that has been initialized through
>> +	 * Set when @writeback has been initialized through
>>   	 * __drm_writeback_connector_init(). A plain &struct drm_connector may
>>   	 * be created with DRM_MODE_CONNECTOR_WRITEBACK without being a
>>   	 * writeback connector, so drm_connector_cleanup() keys the writeback
>>   	 * teardown off this flag rather than the connector type.
>>   	 */
>>   	bool wb_initialized;
>>   
>> -	/**
>> -	 * @hdmi: HDMI-related variable and properties.
>> -	 */
>> -	struct drm_connector_hdmi hdmi;
>> +	union {
>> +		/**
>> +		 * @hdmi: HDMI-related variable and properties.
>> +		 */
>> +		struct drm_connector_hdmi hdmi;
>> +		/**
>> +		 * @writeback: Writeback related valriables.
>> +		 */
>> +		struct drm_writeback_connector writeback;
>> +	};
> [Severity: High]
> Can placing connector->hdmi and connector->writeback in a union corrupt
> memory during writeback connector teardown in drm_connector_cleanup()?
>
> drm_connector_init_only() unconditionally initializes
> connector->hdmi.infoframes.lock for all connectors, after which
> __drm_writeback_connector_init() initializes connector->writeback in the
> same union storage. When the writeback connector is later cleaned up,
> drm_connector_cleanup() unconditionally touches connector->hdmi fields
> before and after drm_writeback_connector_cleanup():
>
> drivers/gpu/drm/drm_connector.c:drm_connector_cleanup() {
>      ...
> 	if (connector->hdmi.scdc_work_initialized)
> 		cancel_delayed_work_sync(&connector->hdmi.scdc_work);
>
> 	if (connector->wb_initialized)
> 		drm_writeback_connector_cleanup(connector);
>      ...
> 	mutex_destroy(&connector->hdmi_audio.lock);
> 	mutex_destroy(&connector->hdmi.infoframes.lock);
> 	mutex_destroy(&connector->mutex);
>      ...
> }
>
> When spinlock_t is enlarged (for example with CONFIG_DEBUG_SPINLOCK or
> CONFIG_PREEMPT_RT), the fields of struct drm_writeback_connector
> (including job_lock, job_queue, fence_lock, and timeline_name) overlap
> connector->hdmi.scdc_work, connector->hdmi.scdc_work_initialized, and
> connector->hdmi.infoframes.lock. Populating connector->writeback can set
> connector->hdmi.scdc_work_initialized to a non-zero byte and overwrite the
> work and mutex structures, causing drm_connector_cleanup() to pass
> writeback fields to cancel_delayed_work_sync() and mutex_destroy().
>
This seems like a valid concern.

Simple option is obviously to just drop the union. More complicated 
option would be to gate all accesses to each branch of the union with 
test against the connector type.

Does the union really save a significant amount of memory? I get 
sizeof(hdmi) to be 432 and sizeof(writeback) to be 200. So saving 200 
bytes. Is that really worth the extra code complication and associated 
risk of future bugs?

John.

