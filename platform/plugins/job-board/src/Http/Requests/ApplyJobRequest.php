<?php

namespace Botble\JobBoard\Http\Requests;

use Botble\Base\Facades\BaseHelper;
use Botble\Captcha\Facades\Captcha;
use Botble\Support\Http\Requests\Request;
use Illuminate\Validation\Rule;

class ApplyJobRequest extends Request
{
    public function rules(): array
    {
        $rules = [
            'job_type' => Rule::in(['internal', 'external']),
            'email' => 'required|email',
            'message' => 'nullable|max:1000',
        ];

        if ($this->input('job_type') === 'internal') {
            $internalRules = [
                'first_name' => 'required|max:120|min:2',
                'last_name' => 'required|max:120|min:2',
                'phone' => 'nullable|' . BaseHelper::getPhoneValidationRule(),
            ];

            // Message field - check if required
            if (setting('job_board_require_message_in_apply_job', false)) {
                $internalRules['message'] = 'required|max:1000';
            } else {
                $internalRules['message'] = 'nullable|max:1000';
            }

            // Resume field - check if required (only if user doesn't have existing resume)
            $account = auth('account')->user();
            if (setting('job_board_require_resume_in_apply_job', false) && (! $account || ! $account->resume)) {
                $internalRules['resume'] = 'required|file';
            } else {
                $internalRules['resume'] = 'nullable|file';
            }

            // Cover letter field - check if required (only if user doesn't have existing cover letter)
            if (setting('job_board_require_cover_letter_in_apply_job', false) && (! $account || ! $account->cover_letter)) {
                $internalRules['cover_letter'] = 'required|file';
            } else {
                $internalRules['cover_letter'] = 'nullable|file';
            }

            $rules = array_merge($rules, $internalRules);
        }

        if (
            is_plugin_active('captcha') &&
            setting('enable_captcha') &&
            setting('job_board_enable_recaptcha_in_apply_job', 0)
        ) {
            $rules += Captcha::rules();
        }

        return $rules;
    }

    public function attributes(): array
    {
        return [
            'first_name' => __('First Name'),
            'last_name' => __('Last Name'),
            'email' => __('Email'),
            'phone' => __('Phone'),
            'message' => __('Message'),
            'resume' => __('Resume'),
            'cover_letter' => __('Cover letter'),
        ] + (is_plugin_active('captcha') ? Captcha::attributes() : []);
    }
}
