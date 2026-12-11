Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982686;
	b=MCVXptfEC08pcAaYZiSDh0WGMsgCZjvSvB01/a1Yfz82F0Z6kBwqrF7bJp7Umu+PMMl1
	 G4iHhr8f+XexrQGWcJHgB0p8YK/qAX4uv+FkyAUyQmhEEhu2Ib+fKPad+QU6/SWT8fPzr
	 wh3/vi9Tu/y97wJVroenX95bugr2vwz+5bKlKKcd/15GkN19QFbYzA0hc6knwXC81qFaZ
	 b02drgu9VqaArlE4YuuY42oOlB1s070sga6hgfrK1l8vSx7YdNbVEUJq2f5Yz3UmDsAwK
	 lX8thFtEYodTk6Z33GsWaj09nRo5Y/25GkIfhugBWN6cVQKCHLH4RKcmsrq5rJwRExA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=LaKKsKg+YY0rRV4AV90TjVI49FkX40sUjMEPym1SAPc=;
	b=s6Jd4kmy9jK4HNkm/Rq+Fo6Ohx1/UuoGocCgOSaH29rEKHYes5pMF4N/sunUVgzQ6bAv
	 f5SgWUtG1dv5wh35PE9QIZjRc9d9pqCBYADwmpXs9snMu5ifJ/5bP5dtiAOPTBN2VkFU4
	 AmEIHhY3dykBqRrnclXz4U2o1LNJZCiuHbjPsjYuaO1mMia9RpTgd82wVI94EHou4g3dw
	 TrpGoaNjh8Hu5I/UkReLZ9wwCchKV2xgy50gHVcxvOHCAIYcKHTZsy/XR3s9jpN0mb9/u
	 xsQMY+C3Ms+BwoEgbQqaiiCzeLoj2uMDLV1TTNfpK/3jI8ej5qMTkL3caiCUXmarG6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WhbMHLOx;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25555606A6A1
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 09:51:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25555606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WhbMHLOx
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a42b34e930so332544f8f.2
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 01:51:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796982679; x=1797587479; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LaKKsKg+YY0rRV4AV90TjVI49FkX40sUjMEPym1SAPc=;
        b=WhbMHLOxKwy25/yY8DQBNsYGcuH9aJIvtBGWCOIsU1xjj4fygwV33oA2zuyjt6ZrcB
         aprYOYCG2P9QgxHYMgnAYWtEHBIMpI67iAlp0QyrmmYdGdIXUwuJcF0Qq7YvJwXd8D0e
         dJGXk1i2F5ScjH2tdBzdobsHaAAqwEmiQw92XlUrmD27vckUMKx+h6bBrnztkOOX5F6j
         UXV196Ezr4esSmVxw5shDsyQx1RLSUZq+xbO+EC6OdL0EX91JZKmKKf1lYBbhTs2ClVM
         hr6l2bx7wHwiDnQIC+hGFPiMx+Nb4VujlWFe1Ie4TtM3efgaA/+efXdAT4nZF3/HWc7d
         X1Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982679; x=1797587479;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LaKKsKg+YY0rRV4AV90TjVI49FkX40sUjMEPym1SAPc=;
        b=LW7/Ws/teSPj6iuE/DaGOhFDd2rC1btvHczWVMT9stbtAztM8TOMeSnCKGrVp+bcMn
         17zoRBBkQ4OmNJ7aXssdfSvg6Z8Tu/ExH2U2lb0BaKJJ7RPIEbg7JR+1V/g8YqLtGzO9
         l5do2HLPtjwWiFJqA8CFfAOhpNDsjzv5fDnDGOKceTzuhhGn4+tuxYoEea2YgDwMvcjh
         yQi/EDQCTpfc529UGWMCcigAEgFVtjZJt0154YsxZ8PzctpUwrtjPILPcVPuhv8RROXq
         JegQIhPma0aFjdH7SJDTyvhFePKuQhsnkiHWPudc4m5kPwunZVEaj+qRLy8VjCmpe3a+
         vNzg==
X-Gm-Message-State: AB4q+uE725Qy8eRARrsrEv8qx0O20oELSS4bR5/ec9ztsk3vDzIbK3rr
	q3yVkypM9HwfprAoU33GDdoC80CvbcM2qoWOKvCNPzfdCodSBiFeJ4NevkHt+lKDqUyOjlHAyXj
	VK0GmHkk=
X-Gm-Gg: AZFdTZfiBR9ZrcQrMw7CeWk1d8RuoAuJVn3jpIENTWdGrw9wbd2cotHjM4zjGthcFM0
	mxKnNncME+Y0SaBafu6q4rOBTkEH424U21OjaerSpG+aPeU9fa4RtLHq4F9q9fcz/CPTSAaPOCf
	vyi7eNCjLldJ6V+gF+ENllm/CVAUlBo6xJ6OJJ9haq3Az6CA049Ut8/nfT2sx5cVUygbrQw1ZD3
	wCG2Kou+iXO7KqR1+wHL7DlqxuelpsB0nYDfAyUeETcp7agMFJ9kXjNiGpb72nA5dvcgYoBrW2m
	9Xuqq2WhFA1oLwqCT13Mq7Z95cTHPXUxm7HkK/YNREiJVc49COG/vrzfY/nv6uq+IRgokuOGuDE
	OnrzIHea6qIqGEod9r1uDzyxoxUWleOeNa3uQTnQcb34bsq7ZwxW2HrSDbkgf6ZPSkHb/eS6iMR
	3uSvpZT2rybWvszGREUYvfuEGi80PS7LJ4HH2RkujbDtiByHADga8NF1mj2E3attbwTck9dkRPs
	a/IZkjnEzsCe64abpw2oCbSvx8Pbw30eKJwFNKCF1vXK8R1p5AFndLYXt1TJ2yLQwNnwRWWvdps
	dZfYdApdpKAY27ILXODCVkeTvxQlkRf2GwUV+F1LmOydUIi4M0TQcDs=
X-Received: by 2002:a5d:6f15:0:b0:4a7:c7bb:5291 with SMTP id ffacd0b85a97d-4e33cc9cc47mr3228191f8f.19.1796982679508;
        Fri, 11 Dec 2026 01:51:19 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e79946sm4197902f8f.24.2026.12.11.01.51.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:51:19 -0800 (PST)
Message-ID: <cf26a893-159d-4f4f-a4f8-4bf951ceaa90@linaro.org>
Date: Fri, 11 Dec 2026 09:51:18 +0000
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
Subject: Re: [PATCH 00/13] perf vendor events arm64: Update to latest json
 source
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org, Leo Yan <leo.yan@arm.com>,
 John Garry <john.garry@linux.dev>, Mike Leach <mike.leach@arm.com>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <20261210-james-perf-c1-events-v1-0-cd73d5864fa1@linaro.org>
 <sashiko-outbox-261526@kernel.org>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <sashiko-outbox-261526@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 10/12/2026 15:56, sashiko-bot@kernel.org wrote:
> Sashiko has finished reviewing this 13-patch series:
> 
> - Patches 1, 2, 4, 5, 7, 8, and 13: no issues found.
> - Patch 3 ("perf vendor events arm64: Update N3 events and metrics"): 1
>    potential issue (1 Low)
> - Patch 6 ("perf vendor events arm64: Update N1 events and metrics"): 1
>    potential issue (1 Low)
> - Patch 9 ("perf vendor events arm64: Add C1-Nano events and met..."): 2
>    potential issues (1 Medium, 1 Low)
> - Patch 10 ("perf vendor events arm64: Add C1-Pro events and metrics"):
>    2 potential issues (1 Medium, 1 Low)
> - Patch 11 ("perf vendor events arm64: Add C1-Premium events and..."): 4
>    potential issues (4 Medium)
> - Patch 12 ("perf vendor events arm64: Add C1-Ultra events and me..."):
>    4 potential issues (4 Medium)
> 
> Detailed reviews have been sent as separate replies to patches 3, 6, and
> 9-12.
> 

Will try to get some of these fixed in the source data.

